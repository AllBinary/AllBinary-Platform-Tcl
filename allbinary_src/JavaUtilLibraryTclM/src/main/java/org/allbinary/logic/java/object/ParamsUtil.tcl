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

if {[info object isa class ::ParamsUtil]} {
    oo::define ::ParamsUtil superclass ::JObject
} else {
oo::class create ::ParamsUtil {
    superclass ::JObject
}
}

oo::define ::ParamsUtil {
    method initDefaults_ParamsUtil {} {
    }
    method initFields_ParamsUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.java.anyType.ParamsUtil} ::ParamsUtil

namespace eval ::ParamsUtil {
    proc viewParams {params} {
        if {[expr {$params ne {}}]} {
            set stringBuffer [::StringMaker new]
            for {set index 0} {[expr {$index < [$params length]}]} {jpostincr index 1} {
                $stringBuffer append " "
                $stringBuffer append [[$params get $index] getName]
            }
            return [jstr $stringBuffer]
        } else {
            return "Params Null"
        }
    }
}


