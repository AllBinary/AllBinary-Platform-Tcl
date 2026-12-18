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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MultiPlayerGameLayer}

if {[info object isa class ::PickupLayer]} {
    oo::define ::PickupLayer superclass ::MultiPlayerGameLayer
} else {
oo::class create ::PickupLayer {
    superclass ::MultiPlayerGameLayer
}
}

oo::define ::PickupLayer {
    method initDefaults_PickupLayer {} {
        my variable pickedUpLayerInterfaceFactoryInterface destroyed animationInterface
        set pickedUpLayerInterfaceFactoryInterface {}
        set destroyed false
        set animationInterface {}
    }
    method initFields_PickupLayer {} {
        my jset pickedUpLayerInterfaceFactoryInterface [::CountedPickedUpLayerInterfaceFactory::staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY]
        
        my jset animationInterface [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        return
    }
    
    constructor {name remoteInfo total pickedUpLayerInterfaceFactoryInterface animationInterface rectangle viewPosition} {
        my initDefaults_PickupLayer
        next $remoteInfo [[::BasicGroupFactory::getInstance] jget NONE_ARRAY] $name $rectangle $viewPosition
        my initFields_PickupLayer
        my setCollidableInferface [[::CollidableAlwaysPickupNeverCollideBehaviorFactory::getInstance] createBehavior]
        my setLayerWidth 10
        my setLayerHeight 10
        my init $pickedUpLayerInterfaceFactoryInterface $animationInterface
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args pickedUpLayerInterfaceFactoryInterface animationInterface
        my jset pickedUpLayerInterfaceFactoryInterface $pickedUpLayerInterfaceFactoryInterface
        my jset animationInterface $animationInterface
        my setDestroyed false
            return
        }
        return [next {*}$args]
    }
    

    method initXYZ {x y z} {
        my setPosition $x $y $z
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        set viewPosition [my getViewPosition]
        set viewX [$viewPosition getX]
        set viewY [$viewPosition getY]
        [my jget animationInterface] paintXY $graphics $viewX $viewY
            return
        }
        return [next {*}$args]
    }
    

    method paintThreed {graphics} {
        set viewPosition [my getViewPosition]
        set viewX [$viewPosition getX]
        set viewY [$viewPosition getY]
        [my jget animationInterface] paintThreedXYZ $graphics $viewX $viewY 3
    }
    

    method getPickedUpLayerInterfaceFactoryInterface {} {
        return [my jget pickedUpLayerInterfaceFactoryInterface]
    }
    

    method setPickedUp {} {
        my setDestroyed true
    }
    

    method isDestroyed {} {
        return [my jget destroyed]
    }
    

    method setDestroyed {destroyed} {
        my jset destroyed $destroyed
        if {[my isDestroyed]} {
            [::DestroyedLayerProcessor::getInstance] add [self]
        }
    }
    

    method damage {damage damageType} {
    }
    

    method getDamage {damageType} {
        return 0
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        set openGLSurfaceChangedInterface [my jget animationInterface]
        $openGLSurfaceChangedInterface set $gl
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickupLayer} ::PickupLayer {::PickedUpLayerInterface ::PickupableInterface}

namespace eval ::PickupLayer {
}


