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
# package org.allbinary.logic.math

if {[info object isa class ::PrimitiveFloatUtil]} {
    oo::define ::PrimitiveFloatUtil superclass ::JObject
} else {
oo::class create ::PrimitiveFloatUtil {
    superclass ::JObject
}
}

oo::define ::PrimitiveFloatUtil {
    method initDefaults_PrimitiveFloatUtil {} {
    }
    method initFields_PrimitiveFloatUtil {} {
        return
    }
    
    constructor {} {
        my initDefaults_PrimitiveFloatUtil
        next
        my initFields_PrimitiveFloatUtil
    }
    
}
jregisterclass {org.allbinary.logic.math.PrimitiveFloatUtil} ::PrimitiveFloatUtil

namespace eval ::PrimitiveFloatUtil {
    proc getArrayInstance {} {
        return [jarray 0 0.0 {FLOAT}]
    }
}


