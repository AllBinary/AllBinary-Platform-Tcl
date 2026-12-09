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
# package org.allbinary.game

if {[info object isa class ::NullIntermissionEnableListener]} {
    oo::define ::NullIntermissionEnableListener superclass ::JObject
} else {
oo::class create ::NullIntermissionEnableListener {
    superclass ::JObject
}
}

oo::define ::NullIntermissionEnableListener {
    method initDefaults_NullIntermissionEnableListener {} {
    }
    method initFields_NullIntermissionEnableListener {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_NullIntermissionEnableListener
        next
        my initFields_NullIntermissionEnableListener
    }
    

    method notifyIntermission {enable} {
    }
}
jregisterclass {org.allbinary.game.NullIntermissionEnableListener} ::NullIntermissionEnableListener {::IntermissionEnableListenerInterface}

namespace eval ::NullIntermissionEnableListener {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NullIntermissionEnableListener new]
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
        return [::NullIntermissionEnableListener::staticGet_SINGLETON]
    }
}


