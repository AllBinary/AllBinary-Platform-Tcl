#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.string.regex.replace

if {[info object isa class ::Replace]} {
    oo::define ::Replace superclass ::JObject
} else {
oo::class create ::Replace {
    superclass ::JObject
}
}

oo::define ::Replace {
    method initDefaults_Replace {} {
        my variable logUtil j2seUtil REPLACERS_ ALL FOUND_KEY hashMap
        set logUtil {}
        set j2seUtil {}
        set REPLACERS_ {}
        set ALL {}
        set FOUND_KEY {}
        set hashMap {}
    }
    method initFields_Replace {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset j2seUtil [::J2SEUtil::getInstance]
        my jset REPLACERS_ "Replacers: "
        my jset ALL "all"
        my jset FOUND_KEY "found key total: "
        
        return
    }
    
    constructor {args} {
        my initDefaults_Replace
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {String String}]} {
                lassign $jctorArgs key value
                lappend jctorCalls [list jctor_Replace_1 {*}$jctorArgs]
                next 
                my initFields_Replace
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {array_ClassOrInterfaceType array_ClassOrInterfaceType}]} {
                lassign $jctorArgs keys values
                lappend jctorCalls [list jctor_Replace_2 {*}$jctorArgs]
                next 
                my initFields_Replace
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_Replace_3 {*}$jctorArgs]
                next 
                my initFields_Replace
                break
            }
            ::error "No matching Replace constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Replace_1 {key value} {
        my jset hashMap [[::StdUtil::getInstance] createHashMap]
        [my jget hashMap] put [jarrayfrom [list $key] {ClassOrInterfaceType}] [jarrayfrom [list $value] {ClassOrInterfaceType}]
    }
    
    method jctor_Replace_2 {keys values} {
        my jset hashMap [[::StdUtil::getInstance] createHashMap]
        [my jget hashMap] put $keys $values
    }
    
    method jctor_Replace_3 {hashMap} {
        my jset hashMap $hashMap
    }
    

    method all {replace} {
        return [my upTo $replace [::Integer::staticGet_MIN_VALUE]]
    }
    

    method upTo {replace total} {
        my variable hashMap
        set newStringBuffer [::StringMaker new]
        set totalNumberOfReplaces 0
        set keys {}
        set values {}
        set keyArray [[my jget j2seUtil] getHashMapAsArray $hashMap]
        set size [$keyArray length]
        for {set index2 0} {[expr {$index2 < $size}]} {jpostincr index2 1} {
            set keys [$keyArray get $index2]
            set values [$hashMap get $keys]
            set foundTotal 0
            set index 0
            set nextKey {}
            set end 0
            set nextSecondKey {}
            set begin2 0
            while {[expr {$index < [string length $replace]}]} {
                set begin [jstringfind $replace [$keys get 0] first $index]
                if {[expr {$begin != [expr {-1}]}]} {
                    jpostincr foundTotal 1
                    if {[expr {[jrem $foundTotal 100] == 0}]} {
                        puts [jstr [string cat [my jget FOUND_KEY] [jstr $foundTotal]]]
                    }
                    set nextKey [$keys get 0]
                    set end [jint [expr {$begin + [string length $nextKey]}]]
                    $newStringBuffer delete 0 [$newStringBuffer length]
                    $newStringBuffer append [jsubstring $replace 0 $begin]
                    $newStringBuffer append [$values get 0]
                    set index [$newStringBuffer length]
                    $newStringBuffer append [jsubstring $replace $end [string length $replace]]
                    set replace [jstr $newStringBuffer]
                    if {[expr {[$keys length] > 1}]} {
                        set nextSecondKey [$keys get 1]
                        set begin2 [jstringfind $replace $nextSecondKey first $index]
                        if {[expr {$begin2 != [expr {-1}]}]} {
                            set end2 [jint [expr {$begin2 + [string length $nextSecondKey]}]]
                            $newStringBuffer delete 0 [$newStringBuffer length]
                            $newStringBuffer append [jsubstring $replace 0 $begin2]
                            $newStringBuffer append [$values get 1]
                            set index [$newStringBuffer length]
                            $newStringBuffer append [jsubstring $replace $end2 [string length $replace]]
                            set replace [jstr $newStringBuffer]
                        }
                    }
                    jpostincr totalNumberOfReplaces 1
                    if {[expr {[expr {$total != [::Integer::staticGet_MIN_VALUE]}] && [expr {$totalNumberOfReplaces >= $total}]}]} {
                        break
                    }
                } else {
                    break
                }
            }
        }
        if {[expr {$totalNumberOfReplaces > 0}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget REPLACE]]} {
                [my jget logUtil] putF [string cat "Total Number Of Replaces: " [jstr $totalNumberOfReplaces]] [self] [my jget ALL]
            }
        }
        return $replace
    }
    

    method line {replace} {
        my variable hashMap
        set newStringBuffer [::StringMaker new]
        set totalNumberOfReplaces 0
        set key {}
        set value {}
        set keyArray [[my jget j2seUtil] getHashMapAsArray $hashMap]
        set size [$keyArray length]
        for {set index2 0} {[expr {$index2 < $size}]} {jpostincr index2 1} {
            set key [$keyArray get $index2]
            set value [$hashMap get $key]
            set index 0
            while {[expr {$index < [string length $replace]}]} {
                $newStringBuffer delete 0 [$newStringBuffer length]
                set begin [jstringfind $replace $key first $index]
                if {[expr {$begin != [expr {-1}]}]} {
                    puts [jstr [my jget FOUND_KEY]]
                    set end [jint [expr {[jstringfind $replace [jchar [scan "\n" %c]] first [jint [expr {$begin + [string length $key]}]]] + 1}]]
                    if {[expr {$end >= 0}]} {
                        $newStringBuffer append [jsubstring $replace 0 $begin]
                        set index [$newStringBuffer length]
                        $newStringBuffer append [jsubstring $replace $end [string length $replace]]
                        set replace [jstr $newStringBuffer]
                        jpostincr totalNumberOfReplaces 1
                    }
                } else {
                    break
                }
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget REPLACE]]} {
            [my jget logUtil] putF [string cat "Total Number Of Replaces: " [jstr $totalNumberOfReplaces]] [self] [my jget ALL]
        }
        return $replace
    }
    
}
jregisterclass {org.allbinary.logic.string.regex.replace.Replace} ::Replace

namespace eval ::Replace {
    proc main {args} {
        try {
            set stringUtil [::StringUtil::getInstance]
            set appUrlGlobals [::AppUrlGlobals new]
            $appUrlGlobals setWebappPath "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools"
            ::URLGLOBALS::init $appUrlGlobals
            set testString "\"super gun\" big tank \"goodgunriflegun"
            set replace [::Replace new "gun" "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"]
            puts [jstr [string cat "Old String: " $testString]]
            set testString [$replace all $testString]
            puts [jstr [string cat "New String: " $testString]]
            set replaceCat [::Replace new "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz" [$stringUtil jget EMPTY_STRING]]
            set testString [$replaceCat all $testString]
            puts [jstr [string cat "New String: " $testString]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
}


