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

if {[info object isa class ::MethodUtil]} {
    oo::define ::MethodUtil superclass ::JObject
} else {
oo::class create ::MethodUtil {
    superclass ::JObject
}
}

oo::define ::MethodUtil {
    method initDefaults_MethodUtil {} {
    }
    method initFields_MethodUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.java.anyType.MethodUtil} ::MethodUtil

namespace eval ::MethodUtil {
    proc viewAll {myClass lineBreak} {
        set stringBuffer [::StringMaker new]
        set method [$myClass getMethods]
        $stringBuffer append "Methods: "
        $stringBuffer append $lineBreak
        for {set index 0} {[expr {$index < [$method length]}]} {jpostincr index 1} {
            $stringBuffer append [[[$method get $index] getReturnType] getName]
            $stringBuffer append " "
            $stringBuffer append [[$method get $index] getName]
            $stringBuffer append "("
            ::ParamsUtil::viewParams [[$method get $index] getParameterTypes]
            $stringBuffer append ")"
            $stringBuffer append $lineBreak
        }
        return [jstr $stringBuffer]
    }
}


