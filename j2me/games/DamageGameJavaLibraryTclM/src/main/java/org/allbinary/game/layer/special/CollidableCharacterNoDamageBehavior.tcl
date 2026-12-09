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
# package org.allbinary.game.layer.special
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollidableDestroyableDamageableBehavior}

if {[info object isa class ::CollidableCharacterNoDamageBehavior]} {
    oo::define ::CollidableCharacterNoDamageBehavior superclass ::CollidableDestroyableDamageableBehavior
} else {
oo::class create ::CollidableCharacterNoDamageBehavior {
    superclass ::CollidableDestroyableDamageableBehavior
}
}

oo::define ::CollidableCharacterNoDamageBehavior {
    method initDefaults_CollidableCharacterNoDamageBehavior {} {
    }
    method initFields_CollidableCharacterNoDamageBehavior {} {
        return
    }
    
    constructor {collidable} {
        my initDefaults_CollidableCharacterNoDamageBehavior
        next $collidable
        my initFields_CollidableCharacterNoDamageBehavior
    }
    

    method collide {ownerLayer collidableInterfaceCompositeInterface} {
        set collisionTypeFactory [::CollisionTypeFactory::getInstance]
        set collisionType [[$collidableInterfaceCompositeInterface getCollidableInferface] getCollisionTypeWith $ownerLayer]
        if {[expr {$collisionType eq [$collisionTypeFactory jget PICKUP]}]} {
            set collidableDestroyableDamageableLayer $ownerLayer
            [$collidableDestroyableDamageableLayer getPickupBehavior] doPickupLayer $collidableInterfaceCompositeInterface
        } else {
        }
    }
    

    method collideInterface {ownerLayer collidableInterfaceCompositeInterface} {
        ::ForcedLogUtil::log [[my jget commonStrings] jget NOT_IMPLEMENTED] [self]
    }
}
jregisterclass {org.allbinary.game.layer.special.CollidableCharacterNoDamageBehavior} ::CollidableCharacterNoDamageBehavior

namespace eval ::CollidableCharacterNoDamageBehavior {
}


