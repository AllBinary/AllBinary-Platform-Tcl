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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayerCircularPool}

if {[info object isa class ::PickupLayerCircularStaticPool]} {
    oo::define ::PickupLayerCircularStaticPool superclass ::AllBinaryLayerCircularPool
} else {
oo::class create ::PickupLayerCircularStaticPool {
    superclass ::AllBinaryLayerCircularPool
}
}

oo::define ::PickupLayerCircularStaticPool {
    method initDefaults_PickupLayerCircularStaticPool {} {
    }
    method initFields_PickupLayerCircularStaticPool {} {
        return
    }
    
    constructor {} {
        my initDefaults_PickupLayerCircularStaticPool
        next
        my initFields_PickupLayerCircularStaticPool
    }
    
    

    method getInstanceXYZ {pickedUpLayerInterfaceFactoryInterface x y z} {
        set pickupLayer [my getNextInstance]
        $pickupLayer initXYZ $x $y $z
        $pickupLayer init $pickedUpLayerInterfaceFactoryInterface [$pickedUpLayerInterfaceFactoryInterface getAnimationInterface]
        return $pickupLayer
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool} ::PickupLayerCircularStaticPool

namespace eval ::PickupLayerCircularStaticPool {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::PickupLayerCircularStaticPool new]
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
        return [::PickupLayerCircularStaticPool::staticGet_SINGLETON]
    }
}


