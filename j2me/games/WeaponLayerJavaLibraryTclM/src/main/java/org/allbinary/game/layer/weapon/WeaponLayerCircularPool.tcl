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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayerCircularPool}

if {[info object isa class ::WeaponLayerCircularPool]} {
    oo::define ::WeaponLayerCircularPool superclass ::AllBinaryLayerCircularPool
} else {
oo::class create ::WeaponLayerCircularPool {
    superclass ::AllBinaryLayerCircularPool
}
}

oo::define ::WeaponLayerCircularPool {
    method initDefaults_WeaponLayerCircularPool {} {
    }
    method initFields_WeaponLayerCircularPool {} {
        return
    }
    
    constructor {} {
        my initDefaults_WeaponLayerCircularPool
        next
        my initFields_WeaponLayerCircularPool
    }
    

    method getInstanceWeaponLayer {sourceLayerInterface x y z angle otherAngle weaponProperties scoreable} {
        set weaponLayer [my [jsupermethod [self class] getNextInstance]]
        $weaponLayer initXYZ $x $y $z
        $weaponLayer init $sourceLayerInterface $angle $otherAngle $weaponProperties $scoreable
        return $weaponLayer
    }
}
jregisterclass {org.allbinary.game.layer.weapon.WeaponLayerCircularPool} ::WeaponLayerCircularPool

namespace eval ::WeaponLayerCircularPool {
}


