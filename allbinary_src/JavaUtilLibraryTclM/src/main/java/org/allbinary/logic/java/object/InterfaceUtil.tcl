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
# package org.allbinary.logic.java.anyType

if {[info object isa class ::InterfaceUtil]} {
    oo::define ::InterfaceUtil superclass ::JObject
} else {
oo::class create ::InterfaceUtil {
    superclass ::JObject
}
}

oo::define ::InterfaceUtil {
    method initDefaults_InterfaceUtil {} {
    }
    method initFields_InterfaceUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
    
}
jregisterclass {org.allbinary.logic.java.anyType.InterfaceUtil} ::InterfaceUtil

namespace eval ::InterfaceUtil {
    proc viewAll {myClass lineBreak} {
        set stringBuffer [::StringMaker new]
        set interfaces [$myClass getInterfaces]
        $stringBuffer append $lineBreak
        $stringBuffer append "Interfaces: "
        $stringBuffer append $lineBreak
        for {set index 0} {[expr {$index < [$interfaces length]}]} {jpostincr index 1} {
            $stringBuffer append "Interface: "
            $stringBuffer append [[$interfaces get $index] getName]
            $stringBuffer append $lineBreak
        }
        return [jstr $stringBuffer]
    }
    proc getClass {interfaceName interfaces} {
        if {[expr {[expr {[expr {$interfaceName ne {}}] && [expr {$interfaces ne {}}]}] && [expr {[$interfaces length] > 0}]}]} {
            for {set index 0} {[expr {$index < [$interfaces length]}]} {jpostincr index 1} {
                if {[expr {[[[$interfaces get $index] getName] indexOf $interfaceName] >= 0}]} {
                    return [$interfaces get $index]
                }
            }
        }
        return {}
    }
    proc isImplemented {args} {
        if {[llength $args] == 2 && [joverload $args {Class Any}]} {return [isImplemented_overload0 {*}$args]}
        if {[llength $args] == 2 && [joverload $args {String Any}]} {return [isImplemented_overload1 {*}$args]}
        if {[llength $args] ni {2 2}} {::error [jexception NoSuchMethodError "isImplemented with [llength $args] arguments"]}
        ::error "No matching overload for isImplemented"
    }
    proc isImplemented_overload0 {clazz anyType} {
        set classes [[jclassname $anyType] getInterfaces]
        for {set index 0} {[expr {$index < [$classes length]}]} {jpostincr index 1} {
            if {[expr {[[$clazz getName] compareTo [[$classes get $index] getName]] == 0}]} {
                return true
            }
        }
        return false
    }
    proc isImplemented_overload1 {className anyType} {
        set classes [[jclassname $anyType] getInterfaces]
        for {set index 0} {[expr {$index < [$classes length]}]} {jpostincr index 1} {
            if {[expr {[[[$classes get $index] getName] indexOf $className] == 0}]} {
                return true
            }
        }
        return false
    }
    proc isImplementedView {clazz anyType} {
        set stringBuffer [::StringMaker new]
        set classes [[jclassname $anyType] getInterfaces]
        $stringBuffer append "isImplementedView: \n"
        for {set index 0} {[expr {$index < [$classes length]}]} {jpostincr index 1} {
            $stringBuffer append [$clazz getName]
            $stringBuffer append " should be = "
            $stringBuffer append [[$classes get $index] getName]
            $stringBuffer append [[$classes get $index] getName]
            $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        }
        return [jstr $stringBuffer]
    }
}


