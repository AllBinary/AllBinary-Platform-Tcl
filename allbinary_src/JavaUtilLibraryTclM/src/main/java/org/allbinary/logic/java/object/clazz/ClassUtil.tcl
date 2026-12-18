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
# package org.allbinary.logic.java.anyType.clazz

if {[info object isa class ::ClassUtil]} {
    oo::define ::ClassUtil superclass ::JObject
} else {
oo::class create ::ClassUtil {
    superclass ::JObject
}
}

oo::define ::ClassUtil {
    method initDefaults_ClassUtil {} {
    }
    method initFields_ClassUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.java.anyType.clazz.ClassUtil} ::ClassUtil

namespace eval ::ClassUtil {
    proc viewAll {args} {
        if {[llength $args] == 2 && [joverload $args {Any String}]} {return [viewAll_overload0 {*}$args]}
        if {[llength $args] == 2 && [joverload $args {Class String}]} {return [viewAll_overload1 {*}$args]}
        if {[llength $args] ni {2 2}} {::error [jexception NoSuchMethodError "viewAll with [llength $args] arguments"]}
        ::error "No matching overload for viewAll"
    }
    proc viewAll_overload0 {anyType lineBreak} {
        if {[expr {$anyType ne {}}]} {
            return [::ClassUtil::viewAll [jclassname $anyType] $lineBreak]
        } else {
            return "Object Null"
        }
    }
    proc viewAll_overload1 {myClass lineBreak} {
        if {[expr {$myClass ne {}}]} {
            set stringBuffer [::StringMaker new]
            set classes [$myClass getClasses]
            $stringBuffer append $lineBreak
            $stringBuffer append "Class: "
            $stringBuffer append [$myClass getName]
            $stringBuffer append " uses "
            $stringBuffer appendint [$classes length]
            $stringBuffer append " other classes"
            $stringBuffer append $lineBreak
            $stringBuffer append $lineBreak
            $stringBuffer append "Classes: "
            $stringBuffer append $lineBreak
            for {set index 0} {[expr {$index < [$classes length]}]} {jpostincr index 1} {
                $stringBuffer append "Class: "
                $stringBuffer append [[$classes get $index] getName]
                $stringBuffer append $lineBreak
            }
            $stringBuffer append [::InterfaceUtil::viewAll $myClass $lineBreak]
            $stringBuffer append $lineBreak
            $stringBuffer append [::ConstructorUtil::viewAll $myClass $lineBreak]
            $stringBuffer append $lineBreak
            $stringBuffer append [::MethodUtil::viewAll $myClass $lineBreak]
            return [jstr $stringBuffer]
        } else {
            return "Class Null"
        }
    }
}


