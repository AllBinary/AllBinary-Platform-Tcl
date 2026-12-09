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
# package org.allbinary.content

if {[info object isa class ::NotificationUtil]} {
    oo::define ::NotificationUtil superclass ::JObject
} else {
oo::class create ::NotificationUtil {
    superclass ::JObject
}
}

oo::define ::NotificationUtil {
    method initDefaults_NotificationUtil {} {
    }
    method initFields_NotificationUtil {} {
        return
    }

    constructor {} {
        my initDefaults_NotificationUtil
        next
        my initFields_NotificationUtil
    }
    
    

    method notify {command resource message} {
    }
}
jregisterclass {org.allbinary.content.NotificationUtil} ::NotificationUtil

namespace eval ::NotificationUtil {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NotificationUtil new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::NotificationUtil::staticGet_SINGLETON]
    }
}


