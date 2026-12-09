# Generated Code Do Not Modify
# package org.allbinary.animation

if {[info object isa class ::PathParser]} {
    oo::define ::PathParser superclass ::JObject
} else {
oo::class create ::PathParser {
    superclass ::JObject
}
}

oo::define ::PathParser {
    method initDefaults_PathParser {} {
    }
    method initFields_PathParser {} {
        return
    }

    constructor {} {
        my initDefaults_PathParser
        next
        my initFields_PathParser
    }
    
    
    
}
jregisterclass {org.allbinary.animation.PathParser} ::PathParser

namespace eval ::PathParser {
    proc tokenize {d} {
        set tokens [::BasicArrayListD new]
        set sb [::StringBuffer new]
        for {set i 0} {[expr {$i < [string length $d]}]} {jpostincr i 1} {
            set c [scan [string index $d $i] %c]
            if {[expr {[expr {[expr {[expr {[expr {$c == [scan " " %c]}] || [expr {$c == [scan "," %c]}]}] || [expr {$c == [scan "\t" %c]}]}] || [expr {$c == [scan "\n" %c]}]}] || [expr {$c == [scan "\r" %c]}]}]} {
                if {[expr {[$sb length] > 0}]} {
                    $tokens add [jstr $sb]
                    $sb setLength 0
                }
            } elseif {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {$c == [scan "M" %c]}] || [expr {$c == [scan "m" %c]}]}] || [expr {$c == [scan "L" %c]}]}] || [expr {$c == [scan "l" %c]}]}] || [expr {$c == [scan "V" %c]}]}] || [expr {$c == [scan "v" %c]}]}] || [expr {$c == [scan "C" %c]}]}] || [expr {$c == [scan "c" %c]}]}] || [expr {$c == [scan "Z" %c]}]}] || [expr {$c == [scan "z" %c]}]}]} {
                if {[expr {[$sb length] > 0}]} {
                    $tokens add [jstr $sb]
                    $sb setLength 0
                }
                $tokens add [jchar $c]
            } else {
                $sb append [jchar $c]
            }
        }
        if {[expr {[$sb length] > 0}]} {
            $tokens add [jstr $sb]
        }
        set res [jarray [$tokens size] {} {ClassOrInterfaceType}]
        $tokens toArrayType $res
        return $res
    }
    proc parsePath {d outX outY maxPoints} {
        set tokens [::PathParser::tokenize $d]
        set count [jarrayfrom [list 0] {INT}]
        set fixedPoint [::FixedPoint::getInstance]
        set curX 0
        set curY 0
        set startX 0
        set startY 0
        set idx 0
        while {[expr {$idx < [$tokens length]}]} {
            set tok [$tokens get [jpostincr idx 1]]
            set cmd [scan [string index $tok 0] %c]
            if {[expr {[expr {$cmd == [scan "M" %c]}] || [expr {$cmd == [scan "m" %c]}]}]} {
                set x [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                set y [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                if {[expr {$cmd == [scan "m" %c]}]} {
                    set x [jint [expr {$x + $curX}]]
                    set y [jint [expr {$y + $curY}]]
                }
                set curX $x
                set curY $y
                set startX $x
                set startY $y
                $outX set [$count get 0] $curX
                $outY set [$count get 0] $curY
                $count postinc 0 1
            } elseif {[expr {[expr {$cmd == [scan "L" %c]}] || [expr {$cmd == [scan "l" %c]}]}]} {
                set x [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                set y [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                if {[expr {$cmd == [scan "l" %c]}]} {
                    set x [jint [expr {$x + $curX}]]
                    set y [jint [expr {$y + $curY}]]
                }
                set curX $x
                set curY $y
                $outX set [$count get 0] $curX
                $outY set [$count get 0] $curY
                $count postinc 0 1
            } elseif {[expr {[expr {$cmd == [scan "V" %c]}] || [expr {$cmd == [scan "v" %c]}]}]} {
                set y [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                if {[expr {$cmd == [scan "v" %c]}]} {
                    set y [jint [expr {$y + $curY}]]
                }
                set curY $y
                $outX set [$count get 0] $curX
                $outY set [$count get 0] $curY
                $count postinc 0 1
            } elseif {[expr {[expr {$cmd == [scan "C" %c]}] || [expr {$cmd == [scan "c" %c]}]}]} {
                set x1 [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                set y1 [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                set x2 [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                set y2 [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                set x3 [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                set y3 [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                if {[expr {$cmd == [scan "c" %c]}]} {
                    set x1 [jint [expr {$x1 + $curX}]]
                    set y1 [jint [expr {$y1 + $curY}]]
                    set x2 [jint [expr {$x2 + $curX}]]
                    set y2 [jint [expr {$y2 + $curY}]]
                    set x3 [jint [expr {$x3 + $curX}]]
                    set y3 [jint [expr {$y3 + $curY}]]
                }
                [::PGUtil::getInstance] flattenCubicBezier $curX $curY $x1 $y1 $x2 $y2 $x3 $y3 $outX $outY $count $maxPoints
                set curX $x3
                set curY $y3
            } elseif {[expr {[expr {$cmd == [scan "Z" %c]}] || [expr {$cmd == [scan "z" %c]}]}]} {
                set curX $startX
                set curY $startY
                $outX set [$count get 0] $curX
                $outY set [$count get 0] $curY
                $count postinc 0 1
            }
            while {[expr {[expr {$idx < [$tokens length]}] && [expr {![::PathParser::isCommand [$tokens get $idx]]}]}]} {
                if {[expr {[expr {[expr {[expr {$cmd == [scan "M" %c]}] || [expr {$cmd == [scan "m" %c]}]}] || [expr {$cmd == [scan "L" %c]}]}] || [expr {$cmd == [scan "l" %c]}]}]} {
                    set x [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                    set y [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                    if {[expr {[expr {$cmd == [scan "m" %c]}] || [expr {$cmd == [scan "l" %c]}]}]} {
                        set x [jint [expr {$x + $curX}]]
                        set y [jint [expr {$y + $curY}]]
                    }
                    set curX $x
                    set curY $y
                    $outX set [$count get 0] $curX
                    $outY set [$count get 0] $curY
                    $count postinc 0 1
                } elseif {[expr {[expr {$cmd == [scan "V" %c]}] || [expr {$cmd == [scan "v" %c]}]}]} {
                    set y [$fixedPoint toFixed [string trim [$tokens get [jpostincr idx 1]]]]
                    if {[expr {$cmd == [scan "v" %c]}]} {
                        set y [jint [expr {$y + $curY}]]
                    }
                    set curY $y
                    $outX set [$count get 0] $curX
                    $outY set [$count get 0] $curY
                    $count postinc 0 1
                }
            }
        }
        return [$count get 0]
    }
    proc isCommand {tok} {
        set c [scan [string index $tok 0] %c]
        return [expr {[jstringfind "MmLlVvCcZz" [jchar $c] first] >= 0}]
    }
}


