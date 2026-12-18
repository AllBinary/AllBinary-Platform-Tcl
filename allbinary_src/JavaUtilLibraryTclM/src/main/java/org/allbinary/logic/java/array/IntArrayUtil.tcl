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
# package org.allbinary.logic.java.array

if {[info object isa class ::IntArrayUtil]} {
    oo::define ::IntArrayUtil superclass ::JObject
} else {
oo::class create ::IntArrayUtil {
    superclass ::JObject
}
}

oo::define ::IntArrayUtil {
    method initDefaults_IntArrayUtil {} {
    }
    method initFields_IntArrayUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
}
jregisterclass {org.allbinary.logic.java.array.IntArrayUtil} ::IntArrayUtil

namespace eval ::IntArrayUtil {
    proc toString1 {args} {
        if {[llength $args] == 1 && [joverload $args {array_INT}]} {return [toString1_overload0 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {array_ArrayType}]} {return [toString1_overload1 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {array_ArrayType}]} {return [toString1_overload2 {*}$args]}
        if {[llength $args] ni {1 1 1}} {::error [jexception NoSuchMethodError "toString with [llength $args] arguments"]}
        ::error "No matching overload for toString"
    }
    proc toString1_overload0 {array} {
        set stringBuffer [::StringMaker new]
        for {set index 0} {[expr {$index < [$array length]}]} {jpostincr index 1} {
            $stringBuffer appendint [$array get $index]
            if {[expr {$index < [$array length]}]} {
                $stringBuffer append ", "
            }
        }
        return [jstr $stringBuffer]
    }
    proc toString1_overload1 {array} {
        set stringBuffer [::StringMaker new]
        for {set index 0} {[expr {$index < [$array length]}]} {jpostincr index 1} {
            $stringBuffer append "\{"
            for {set index2 0} {[expr {$index2 < [[$array get $index] length]}]} {jpostincr index2 1} {
                $stringBuffer appendint [jint [{*}[$array rowCommand $index] get $index2]]
                if {[expr {$index2 < [jint [expr {[[$array get $index] length] - 1}]]}]} {
                    $stringBuffer append ", "
                }
            }
            $stringBuffer append "\}"
            if {[expr {$index < [jint [expr {[$array length] - 1}]]}]} {
                $stringBuffer append ", \n"
            }
        }
        return [jstr $stringBuffer]
    }
    proc toString1_overload2 {array} {
        set stringBuffer [::StringMaker new]
        for {set index 0} {[expr {$index < [$array length]}]} {jpostincr index 1} {
            $stringBuffer append "\{"
            for {set index2 0} {[expr {$index2 < [[$array get $index] length]}]} {jpostincr index2 1} {
                $stringBuffer append "\{"
                for {set index3 0} {[expr {$index3 < [[{*}[$array rowCommand $index] get $index2] length]}]} {jpostincr index3 1} {
                    $stringBuffer appendint [jint [{*}[[$array get $index] rowCommand $index2] get $index3]]
                    if {[expr {$index3 < [jint [expr {[[{*}[$array rowCommand $index] get $index2] length] - 1}]]}]} {
                        $stringBuffer append ", "
                    }
                }
                $stringBuffer append "\}"
                if {[expr {$index2 < [jint [expr {[[$array get $index] length] - 1}]]}]} {
                    $stringBuffer append ", "
                }
            }
            $stringBuffer append "\}"
            if {[expr {$index < [jint [expr {[$array length] - 1}]]}]} {
                $stringBuffer append ", \n"
            }
        }
        return [jstr $stringBuffer]
    }
}


