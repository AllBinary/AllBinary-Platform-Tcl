# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

if {[info object isa class ::CollidableRTSBehavior]} {
    oo::define ::CollidableRTSBehavior superclass ::CollidableDestroyableDamageableBehavior
} else {
oo::class create ::CollidableRTSBehavior {
    superclass ::CollidableDestroyableDamageableBehavior
}
}

oo::define ::CollidableRTSBehavior {
    method initDefaults_CollidableRTSBehavior {} {
    }
    method initFields_CollidableRTSBehavior {} {
        return
    }
    
    constructor {collidable} {
        my initDefaults_CollidableRTSBehavior
        next $collidable
        my initFields_CollidableRTSBehavior
    }
    

    method isCollision {ownerLayer collidableInterfaceCompositeInterface} {
        set collisionTypeFactory [::CollisionTypeFactory::getInstance]
        set collisionType [[$collidableInterfaceCompositeInterface getCollidableInferface] getCollisionTypeWith $ownerLayer]
        if {[expr {$collisionType eq [$collisionTypeFactory jget PICKUP]}]} {
        } elseif {[expr {$collisionType eq [$collisionTypeFactory jget COLLISION]}]} {
            return [my [jsupermethod [self class] isCollision] $ownerLayer $collidableInterfaceCompositeInterface]
        } else {
            if {[expr {[expr {[expr {[expr {[$collidableInterfaceCompositeInterface getX2] <= [$ownerLayer getXP]}] || [expr {[$collidableInterfaceCompositeInterface getY2] <= [$ownerLayer getYP]}]}] || [expr {[$collidableInterfaceCompositeInterface getYP] >= [$ownerLayer getY2]}]}] || [expr {[$collidableInterfaceCompositeInterface getXP] >= [$ownerLayer getX2]}]}]} {
                return false
            } else {
                return true
            }
        }
        return false
    }
    

    method collide {ownerLayer collidableInterfaceCompositeInterface} {
        set collisionTypeFactory [::CollisionTypeFactory::getInstance]
        set collisionType [[$collidableInterfaceCompositeInterface getCollidableInferface] getCollisionTypeWith $ownerLayer]
        if {[expr {$collisionType eq [$collisionTypeFactory jget PICKUP]}]} {
        } elseif {[expr {$collisionType eq [$collisionTypeFactory jget COLLISION]}]} {
            my [jsupermethod [self class] collide] $ownerLayer $collidableInterfaceCompositeInterface
        } else {
            my collideNone $ownerLayer $collidableInterfaceCompositeInterface
        }
    }
    

    method collideNone {ownerLayer collidableInterface} {
    }
}
jregisterclass {org.allbinary.game.layer.CollidableRTSBehavior} ::CollidableRTSBehavior

namespace eval ::CollidableRTSBehavior {
}


