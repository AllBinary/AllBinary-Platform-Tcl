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
# package org.allbinary.game.ag.layer.pickup.life

if {[info object isa class ::LifeResources]} {
    oo::define ::LifeResources superclass ::JObject
} else {
oo::class create ::LifeResources {
    superclass ::JObject
}
}

oo::define ::LifeResources {
    method initDefaults_LifeResources {} {
        my variable RESOURCE
        set RESOURCE {}
    }
    method initFields_LifeResources {} {
        my jset RESOURCE "life_drop_20_by_20.png"
        return
    }
    
    constructor {} {
        my initDefaults_LifeResources
        next
        my initFields_LifeResources
    }
    
}
jregisterclass {org.allbinary.game.ag.layer.pickup.life.LifeResources} ::LifeResources

namespace eval ::LifeResources {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::LifeResources new]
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
        return [::LifeResources::staticGet_SINGLETON]
    }
}


