#!/usr/bin/env bash

# Sources the Tcl files the Tcl converter generated with Cygwin tclsh after the hand written runtime and the Tcl sources
# of the dependencies (META-INF/tcl/src of their jars), then checks and runs them. This project's sources are written to
# <output>/src.
# 1. Sourcing parses every file and creates every TclOO class and namespace, so syntax and definition errors fail.
# 2. Tcl check strength (12-09, Teal/C3/Hare precedent): every proc of a project class namespace and every method and
#    constructor of a project class is compiled to bytecode (tcl::unsupported::disassemble); a body with a syntax error
#    (an unbalanced bracket or brace, a bad expr) compiles to a "syntax" instruction and fails the project.
# 3. The static initializer of every project class runs, in class name order: its jclinit (the static blocks) and every
#    static field initializer (each staticGet_ proc of the class namespace; a proc that only calls the accessor of an
#    inherited interface field is not one). A Java exception (a throwable object) a static initializer leaves is
#    reported and the run goes on (Java ExceptionInInitializerError); the run ends with the line
#    "Tcl static initializers run: N (K left an exception)", where N must be the "Tcl static initializers to run: N" the
#    run printed first. A crash, a non-zero exit, a timeout (TCL_RUN_TIMEOUT seconds, default 900), a Tcl error outside
#    the static initializers or a missing or mismatched final line fails the project. Started threads are not run.
# 4. Check strength 2 (12-09, Nu precedent: a Java exception one leaves is reported, a Nu error fails the module): a plain
#    Tcl error (not a Java throwable: an unknown command, a wrong argument count, a bad expr) a static initializer leaves
#    is a conversion or runtime defect and fails the project ("Tcl static initializer Tcl errors ...: E" must be 0).
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$6"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"
run_timeout="${TCL_RUN_TIMEOUT:-900}"
case "$run_timeout" in ''|*[!0-9]*) run_timeout=900;; esac

if [ ! -d "$source_dir" ]; then
    echo "No Tcl sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"

check="$object_dir/check.tcl"
{
    # allbinary_java.tcl first, then the java/... classes (each sources the class it extends)
    for runtime in "$runtime_dir"/*.tcl; do echo "source {$runtime}"; done
    find "$runtime_dir" -mindepth 2 -type f -name '*.tcl' | sort | while IFS= read -r file; do echo "source {$file}"; done
    # The dependency and project files: a class whose superclass is not sourced yet fails (TclOO deletes it) and is
    # sourced again after the others until a pass sources nothing more
    echo "set dependencyFiles {}"
    echo "set projectFiles {}"
    if [ -d "$dependency_dir/src" ]; then
        find "$dependency_dir/src" -type f -name '*.tcl' | sort | while IFS= read -r file; do echo "lappend dependencyFiles {$file}"; done
    fi
    find "$source_dir" -type f -name '*.tcl' | sort | while IFS= read -r file; do echo "lappend projectFiles {$file}"; done
    cat <<'TCL'
# A class of this project replaces a dependency class with the same name like the Java class path
proc classNames {file} {
    set channel [open $file]
    set text [read $channel]
    close $channel
    return [regexp -all -inline -line {^oo::class create ::(\S+)} $text]
}
set projectClasses {}
foreach file $projectFiles {
    foreach {match name} [classNames $file] { dict set projectClasses $name 1 }
}
set pending {}
foreach file $dependencyFiles {
    set replaced 0
    foreach {match name} [classNames $file] {
        if {[dict exists $projectClasses $name]} { set replaced 1 }
    }
    if {!$replaced} { lappend pending $file }
}
lappend pending {*}$projectFiles
while {[llength $pending] > 0} {
    set failed {}
    set lastError ""
    foreach file $pending {
        if {[catch {uplevel #0 [list source $file]} message options]} {
            lappend failed $file
            set lastError [dict get $options -errorinfo]
        }
    }
    if {[llength $failed] == [llength $pending]} {
        # A dependency class whose superclass is in an optional dependency of that dependency (ThreadPool of a platform
        # thread library) can not be sourced: only a project file that can not be sourced fails the build
        set projectFailed 0
        foreach file $failed {
            if {[lsearch -exact $projectFiles $file] >= 0} { set projectFailed 1 }
        }
        if {!$projectFailed} {
            puts "Tcl dependency files not sourced (optional dependencies): [llength $failed]"
            break
        }
        puts stderr $lastError
        exit 1
    }
    set pending $failed
}

# Tcl check strength (12-09): compile every proc and method body of the project classes. Tcl compiles a body when it
# first runs, so a body nothing calls was never checked: a syntax error in it compiles to a "syntax" instruction.
set jcheckClasses [lsort [dict keys $projectClasses]]
set jcheckBodies 0
set jcheckSyntax 0
proc jcheckBody {label words} {
    global jcheckBodies jcheckSyntax
    if {[catch {tcl::unsupported::disassemble {*}$words} code]} {
        # A forward or a method TclOO made (not a body of the converter): nothing to compile
        return
    }
    incr jcheckBodies
    if {[regexp -line {^\s*\(\d+\) syntax\M} $code]} {
        incr jcheckSyntax
        set message {}
        regexp {# "([^\n]*)"\s*\n\s*\(\d+\) push\d? \d+\s*# "-code 1} $code -> message
        puts "Tcl syntax error in $label: $message"
    }
}
foreach cls $jcheckClasses {
    if {![info object isa class ::$cls]} {
        puts "Tcl project class not defined after sourcing: ::$cls"
        incr jcheckSyntax
        continue
    }
    if {[llength [info class constructor ::$cls]]} { jcheckBody "::$cls constructor" [list constructor ::$cls] }
    foreach method [lsort [info class methods ::$cls -private]] {
        jcheckBody "::$cls method $method" [list method ::$cls $method]
    }
    foreach procName [lsort [info procs ::${cls}::*]] {
        jcheckBody "proc $procName" [list proc $procName]
    }
}
puts "Tcl bodies compiled: $jcheckBodies ($jcheckSyntax with a syntax error)"
if {$jcheckSyntax > 0} {
    puts stderr "Tcl compile check failed: $jcheckSyntax"
    exit 1
}

# The static initializer of every project class (Teal/C3 precedent): jclinit (the static blocks) and every static
# field initializer (the staticGet_ procs of the class namespace; an interp alias to a superclass accessor is not one of
# this class). An exception one leaves is reported and the run goes on, like Java's ExceptionInInitializerError.
set jclinitClasses {}
foreach cls $jcheckClasses {
    set getters {}
    foreach getter [lsort [info procs ::${cls}::staticGet_*]] {
        # The accessor of an inherited interface field only calls the declaring class's accessor (not this class's field)
        if {![regexp {^\s*::\S+::staticGet_\S+\s*$} [info body $getter]]} { lappend getters $getter }
    }
    set hasClinit [llength [info procs ::${cls}::jclinit]]
    if {$hasClinit || [llength $getters]} { lappend jclinitClasses [list $cls $hasClinit $getters] }
}
# Started threads are not run (C3/Teal precedent): the runtime Thread.start runs run() at once without the SWT host, so a
# static initializer that starts an endless worker loop (microemu-javase-swt) never returned. Here start only marks the
# thread started and alive.
if {[info object isa class ::Thread]} {
    oo::define ::Thread method start {} {
        if {[my jget started]} {::error [jexception IllegalThreadStateException "thread already started"]}
        my jset started 1
        my jset alive 1
        lappend ::jcheckDeferredThreads [self]
        return
    }
}
set jcheckDeferredThreads {}
puts "Tcl static initializers to run: [llength $jclinitClasses]"
set jclinitRun 0
set jclinitLeft 0
set jclinitTclErrors 0
foreach entry $jclinitClasses {
    lassign $entry cls hasClinit getters
    set script {}
    if {$hasClinit} { lappend script [list ::${cls}::jclinit] }
    foreach getter $getters { lappend script [list $getter] }
    incr jclinitRun
    if {[catch {uplevel #0 [join $script "\n"]} value options]} {
        if {$value ne {} && [info object isa object $value] && [info object isa typeof $value ::JException]} {
            incr jclinitLeft
            if {[catch {$value toString} text]} { set text $value }
            puts "Tcl static initializer ::$cls left exception $text"
        } else {
            # A Tcl error (not a Java throwable): a converter or runtime defect; it fails the project (check strength 2)
            incr jclinitTclErrors
            set lines [split [dict get $options -errorinfo] "\n"]
            puts "Tcl static initializer ::$cls left Tcl error [join [lrange $lines 0 5] { | }]"
        }
    }
}
TCL
    # A static initializer that printed without a line end (System.out.print) does not join the lines below
    echo 'puts ""'
    echo "puts {Tcl sourced: $artifact}"
    echo 'puts "Tcl static initializer Tcl errors (not Java throwables): $jclinitTclErrors, threads started and not run: [llength $jcheckDeferredThreads]"'
    echo 'puts "Tcl static initializers run: $jclinitRun ($jclinitLeft left an exception)"'
    echo 'flush stdout'
    echo 'exit 0'
} > "$check"

echo "Tcl sources: $(find "$source_dir" -name '*.tcl' | wc -l)"
run_log="$object_dir/run.log"
timeout "$run_timeout" "$compiler" "${compiler_flags[@]}" "$check" > "$run_log"
status=$?
cat "$run_log"
expected=""
counted=""
left=""
final=""
tcl_errors=""
while IFS= read -r line; do
    final="$line"
    if [[ "$line" =~ ^Tcl\ static\ initializers\ to\ run:\ ([0-9]+)$ ]]; then
        expected="${BASH_REMATCH[1]}"
    fi
    if [[ "$line" =~ ^Tcl\ static\ initializer\ Tcl\ errors\ \(not\ Java\ throwables\):\ ([0-9]+), ]]; then
        tcl_errors="${BASH_REMATCH[1]}"
    fi
done < "$run_log"
if [[ "$final" =~ ^Tcl\ static\ initializers\ run:\ ([0-9]+)\ \(([0-9]+)\ left\ an\ exception\)$ ]]; then
    counted="${BASH_REMATCH[1]}"
    left="${BASH_REMATCH[2]}"
fi
if [ "$status" = "0" ] && [ -n "$expected" ] && [ -n "$counted" ] && [ "$counted" = "$expected" ] && [ "$tcl_errors" = "0" ]; then
    echo "Tcl checked: $artifact (static initializers $counted, $left left a Java exception, 0 Tcl errors)"
    exit 0
fi
if [ "$status" != "0" ]; then
    echo "Tcl run failed: exit $status"
elif [ -n "$counted" ] && [ "$counted" = "$expected" ] && [ "$tcl_errors" != "0" ]; then
    echo "Tcl run failed: ${tcl_errors:-?} static initializers left a Tcl error (not a Java throwable)"
else
    echo "Tcl run failed: final line '$final' (expected 'Tcl static initializers run: ${expected:-?} (K left an exception)')"
fi
echo "Tcl build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
