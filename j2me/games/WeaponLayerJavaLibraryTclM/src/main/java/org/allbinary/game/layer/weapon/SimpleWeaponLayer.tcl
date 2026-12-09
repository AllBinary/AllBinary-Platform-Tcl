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
# package org.allbinary.game.layer.weapon
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WeaponLayer}

if {[info object isa class ::SimpleWeaponLayer]} {
    oo::define ::SimpleWeaponLayer superclass ::WeaponLayer
} else {
oo::class create ::SimpleWeaponLayer {
    superclass ::WeaponLayer
}
}

oo::define ::SimpleWeaponLayer {
    method initDefaults_SimpleWeaponLayer {} {
    }
    method initFields_SimpleWeaponLayer {} {
        return
    }
    
    
    constructor {name remoteInfo multiPlayerType movement animationInterface destroyedAnimationInterface rectangle viewPosition} {
        my initDefaults_SimpleWeaponLayer
        next $name $remoteInfo $multiPlayerType $movement $animationInterface $destroyedAnimationInterface $rectangle $viewPosition
        my initFields_SimpleWeaponLayer
        my setCollidableInferface [::CollidableWeaponBehavior new true]
    }
}
jregisterclass {org.allbinary.game.layer.weapon.SimpleWeaponLayer} ::SimpleWeaponLayer

namespace eval ::SimpleWeaponLayer {
    proc createDestroyed {} {
        return [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] getProcedural [[::ExplosionResources::getInstance] jget THIRD_EXPLOSION_RESOURCE]] getInstanceAnimation [[::NullIndexedAnimationFactory::getFactoryInstance] getInstance 0]]
    }
}


