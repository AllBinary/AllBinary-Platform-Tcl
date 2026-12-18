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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollidableDestroyableDamageableBehavior}

if {[info object isa class ::CollidableVehicleBehavior]} {
    oo::define ::CollidableVehicleBehavior superclass ::CollidableDestroyableDamageableBehavior
} else {
oo::class create ::CollidableVehicleBehavior {
    superclass ::CollidableDestroyableDamageableBehavior
}
}

oo::define ::CollidableVehicleBehavior {
    method initDefaults_CollidableVehicleBehavior {} {
        my variable totalImpactVelocity halfImpactVelocityX halfImpactVelocityY
        set totalImpactVelocity 0
        set halfImpactVelocityX 0
        set halfImpactVelocityY 0
    }
    method initFields_CollidableVehicleBehavior {} {
        my jset totalImpactVelocity 0
        
        
        return
    }
    
    constructor {collidable} {
        my initDefaults_CollidableVehicleBehavior
        next $collidable
        my initFields_CollidableVehicleBehavior
    }
    

    method collide {ownerLayer collidableInterfaceCompositeInterface} {
        set collisionTypeFactory [::CollisionTypeFactory::getInstance]
        set collisionType [[$collidableInterfaceCompositeInterface getCollidableInferface] getCollisionTypeWith $ownerLayer]
        if {[expr {$collisionType eq [$collisionTypeFactory jget PICKUP]}]} {
            set collidableDestroyableDamageableLayer $ownerLayer
            [$collidableDestroyableDamageableLayer getPickupBehavior] doPickupLayer $collidableInterfaceCompositeInterface
        } elseif {[expr {$collisionType eq [$collisionTypeFactory jget COLLISION]}]} {
            my [jsupermethod [self class] collide] $ownerLayer $collidableInterfaceCompositeInterface
        } else {
            my collideVehicle $ownerLayer $collidableInterfaceCompositeInterface
        }
    }
    

    method collideInterface {ownerLayer collidableInterfaceCompositeInterface} {
        ::ForcedLogUtil::log "Don't Use Interface Version It Is Slower" [self]
    }
    

    method collideVehicle {ownerLayer vehiclePropertiesCompositeInterface} {
        my variable halfImpactVelocityX halfImpactVelocityY
        set ownerVehicleLayerInterface $ownerLayer
        set ownerVehicleProperties [$ownerVehicleLayerInterface getVehicleProperties]
        set vehicleProperties [$vehiclePropertiesCompositeInterface getVehicleProperties]
        set impactVelocityX [expr {[[[$ownerVehicleProperties getVelocityProperties] getVelocityXBasicDecimalP] getUnscaled] - [[[$vehicleProperties getVelocityProperties] getVelocityXBasicDecimalP] getUnscaled]}]
        set impactVelocityY [expr {[[[$ownerVehicleProperties getVelocityProperties] getVelocityYBasicDecimalP] getUnscaled] - [[[$vehicleProperties getVelocityProperties] getVelocityYBasicDecimalP] getUnscaled]}]
        if {[expr {$impactVelocityX != 0}]} {
            my jset halfImpactVelocityX [expr {$impactVelocityX >> 1}]
            [[$ownerVehicleProperties getVelocityProperties] getVelocityXBasicDecimalP] addlong $halfImpactVelocityX
            [[$vehicleProperties getVelocityProperties] getVelocityXBasicDecimalP] addlong $halfImpactVelocityX
        } else {
        }
        if {[expr {$impactVelocityY != 0}]} {
            my jset halfImpactVelocityY [expr {$impactVelocityY >> 1}]
            [[$ownerVehicleProperties getVelocityProperties] getVelocityYBasicDecimalP] addlong $halfImpactVelocityY
            [[$vehicleProperties getVelocityProperties] getVelocityXBasicDecimalP] addlong $halfImpactVelocityY
        } else {
        }
        my collideFriction $ownerVehicleLayerInterface
        my collideFriction $vehiclePropertiesCompositeInterface
        my jset totalImpactVelocity [jlong [expr {$impactVelocityX + $impactVelocityY}]]
    }
    

    method collideFriction {vehiclePropertiesCompositeInterface} {
        set vehicleFrictionProperties [[$vehiclePropertiesCompositeInterface getVehicleProperties] getVehicleFrictionProperties]
        [[$vehiclePropertiesCompositeInterface getVehicleProperties] getVehicleFrictionProperties] friction [[$vehiclePropertiesCompositeInterface getVehicleProperties] getVelocityProperties] [$vehicleFrictionProperties getCrashFrictionNominator]
    }
}
jregisterclass {org.allbinary.game.layer.CollidableVehicleBehavior} ::CollidableVehicleBehavior

namespace eval ::CollidableVehicleBehavior {
}


