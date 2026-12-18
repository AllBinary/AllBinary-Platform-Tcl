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
# package org.allbinary.game.ag.layer.weapon.mine
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CountedPickedUpLayerInterfaceFactory}

if {[info object isa class ::MineCountedPickedUpLayerInterfaceFactory]} {
    oo::define ::MineCountedPickedUpLayerInterfaceFactory superclass ::CountedPickedUpLayerInterfaceFactory
} else {
oo::class create ::MineCountedPickedUpLayerInterfaceFactory {
    superclass ::CountedPickedUpLayerInterfaceFactory
}
}

oo::define ::MineCountedPickedUpLayerInterfaceFactory {
    method initDefaults_MineCountedPickedUpLayerInterfaceFactory {} {
        my variable weaponLayerCircularStaticPool weaponProperties smallIntegerSingletonFactory
        set weaponLayerCircularStaticPool {}
        set weaponProperties {}
        set smallIntegerSingletonFactory {}
    }
    method initFields_MineCountedPickedUpLayerInterfaceFactory {} {
        my jset weaponLayerCircularStaticPool [::MineLayerCircularStaticPool::getInstance]
        my jset weaponProperties [::WeaponProperties new [expr {-1}] [expr {-1}] 0 8000 [jshort 10]]
        my jset smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_MineCountedPickedUpLayerInterfaceFactory
        next [[::PickedUpLayerTypeFactory::getInstance] jget MINE] [::IconLayerFactory::getInstance [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [[::MineWeaponResources::getInstance] jget DROP_ICON_RESOURCE]] getInstance 0] 10 10] [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [[::MineWeaponResources::getInstance] jget DROP_RESOURCE]] getInstance 0]
        my initFields_MineCountedPickedUpLayerInterfaceFactory
    }
    
    

    method getTotal {} {
        return 3
    }
    
    method getNextInstance {args} {
        if {[llength $args] == 4} {
            lassign $args hashtable x y z
        my variable smallIntegerSingletonFactory
        set sourceLayerInterface [$hashtable get [$smallIntegerSingletonFactory getAt 0]]
        set angle [$hashtable get [$smallIntegerSingletonFactory getAt 1]]
        set scoreableInterface $sourceLayerInterface
        return [[my jget weaponLayerCircularStaticPool] getInstanceWeaponLayer $sourceLayerInterface $x $y $z [junbox $angle intValue] 0 [my jget weaponProperties] $scoreableInterface]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory} ::MineCountedPickedUpLayerInterfaceFactory

namespace eval ::MineCountedPickedUpLayerInterfaceFactory {
    variable pickedUpLayerInterfaceFactoryInterfaceValue {}
    variable pickedUpLayerInterfaceFactoryInterfaceSet 0
    proc staticGet_pickedUpLayerInterfaceFactoryInterface {} {
        variable pickedUpLayerInterfaceFactoryInterfaceValue
        variable pickedUpLayerInterfaceFactoryInterfaceSet
        if {!$pickedUpLayerInterfaceFactoryInterfaceSet} {
            set pickedUpLayerInterfaceFactoryInterfaceSet 1
            set pickedUpLayerInterfaceFactoryInterfaceValue [::CountedPickedUpLayerInterfaceFactory::staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY]
        }
        return $pickedUpLayerInterfaceFactoryInterfaceValue
    }
    proc staticSet_pickedUpLayerInterfaceFactoryInterface {value} {
        variable pickedUpLayerInterfaceFactoryInterfaceValue
        variable pickedUpLayerInterfaceFactoryInterfaceSet
        set pickedUpLayerInterfaceFactoryInterfaceSet 1
        set pickedUpLayerInterfaceFactoryInterfaceValue $value
    }
    proc init {} {
        ::MineCountedPickedUpLayerInterfaceFactory::staticSet_pickedUpLayerInterfaceFactoryInterface [::MineCountedPickedUpLayerInterfaceFactory new]
    }
    proc getInstance {} {
        return [::MineCountedPickedUpLayerInterfaceFactory::staticGet_pickedUpLayerInterfaceFactoryInterface]
    }
}


