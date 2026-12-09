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
# package org.allbinary.game.layer.pickup

if {[info object isa class ::CountedPickedUpLayerInterfaceFactoryPool]} {
    oo::define ::CountedPickedUpLayerInterfaceFactoryPool superclass ::JObject
} else {
oo::class create ::CountedPickedUpLayerInterfaceFactoryPool {
    superclass ::JObject
}
}

oo::define ::CountedPickedUpLayerInterfaceFactoryPool {
    method initDefaults_CountedPickedUpLayerInterfaceFactoryPool {} {
        my jset list {}
    }
    method initFields_CountedPickedUpLayerInterfaceFactoryPool {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_CountedPickedUpLayerInterfaceFactoryPool
        next
        my initFields_CountedPickedUpLayerInterfaceFactoryPool
        my jset list [::BasicArrayListD new]
    }
    

    method getList {} {
        return [my jget list]
    }
    
    
}
jregisterclass {org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool} ::CountedPickedUpLayerInterfaceFactoryPool

namespace eval ::CountedPickedUpLayerInterfaceFactoryPool {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::CountedPickedUpLayerInterfaceFactoryPool new]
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
        return [::CountedPickedUpLayerInterfaceFactoryPool::staticGet_SINGLETON]
    }
    proc init {} {
        ::CountedPickedUpLayerInterfaceFactoryPool::staticSet_SINGLETON [::CountedPickedUpLayerInterfaceFactoryPool new]
    }
}


