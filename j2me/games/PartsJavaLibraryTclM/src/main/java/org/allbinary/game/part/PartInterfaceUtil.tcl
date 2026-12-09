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
# package org.allbinary.game.part

if {[info object isa class ::PartInterfaceUtil]} {
    oo::define ::PartInterfaceUtil superclass ::JObject
} else {
oo::class create ::PartInterfaceUtil {
    superclass ::JObject
}
}

oo::define ::PartInterfaceUtil {
    method initDefaults_PartInterfaceUtil {} {
    }
    method initFields_PartInterfaceUtil {} {
        return
    }

    constructor {} {
        my initDefaults_PartInterfaceUtil
        next
        my initFields_PartInterfaceUtil
    }
    
}
jregisterclass {org.allbinary.game.part.PartInterfaceUtil} ::PartInterfaceUtil

namespace eval ::PartInterfaceUtil {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [jarray 0 {} {ClassOrInterfaceType}]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getZeroArray {} {
        return [::PartInterfaceUtil::staticGet_SINGLETON]
    }
}


