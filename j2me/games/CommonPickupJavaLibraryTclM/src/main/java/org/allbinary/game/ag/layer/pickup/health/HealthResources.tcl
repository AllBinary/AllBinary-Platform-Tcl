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
# package org.allbinary.game.ag.layer.pickup.health

if {[info object isa class ::HealthResources]} {
    oo::define ::HealthResources superclass ::JObject
} else {
oo::class create ::HealthResources {
    superclass ::JObject
}
}

oo::define ::HealthResources {
    method initDefaults_HealthResources {} {
        my variable RESOURCE
        set RESOURCE {}
    }
    method initFields_HealthResources {} {
        my jset RESOURCE "health_drop_20_by_20.png"
        return
    }
    
    constructor {} {
        my initDefaults_HealthResources
        next
        my initFields_HealthResources
    }
    
}
jregisterclass {org.allbinary.game.ag.layer.pickup.health.HealthResources} ::HealthResources

namespace eval ::HealthResources {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::HealthResources new]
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
        return [::HealthResources::staticGet_SINGLETON]
    }
}


