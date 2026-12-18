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
# package org.allbinary.game.part.weapon
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicWeaponPart}

if {[info object isa class ::ArcedMultiBeamWeaponPart]} {
    oo::define ::ArcedMultiBeamWeaponPart superclass ::BasicWeaponPart
} else {
oo::class create ::ArcedMultiBeamWeaponPart {
    superclass ::BasicWeaponPart
}
}

oo::define ::ArcedMultiBeamWeaponPart {
    method initDefaults_ArcedMultiBeamWeaponPart {} {
        my variable weaponLayerCircularStaticPool total TOTAL_ANGLE
        set weaponLayerCircularStaticPool {}
        set total 0
        set TOTAL_ANGLE 0
    }
    method initFields_ArcedMultiBeamWeaponPart {} {
        
        
        my jset TOTAL_ANGLE [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]]
        return
    }
    
    constructor {animationInterface sourceLayerInterface weaponLayerCircularStaticPool total weaponProperties scoreableInterface relativeRelationship} {
        my initDefaults_ArcedMultiBeamWeaponPart
        next $animationInterface $sourceLayerInterface $weaponProperties $scoreableInterface $relativeRelationship
        my initFields_ArcedMultiBeamWeaponPart
        my jset total $total
        my jset weaponLayerCircularStaticPool $weaponLayerCircularStaticPool
    }
    

    method processScore {allbinaryLayerManager angle otherAngle weaponProperties scoreableInterface} {
        my variable total
        set increment [jshort [jdiv [jint [expr {$total - 1}]] [my jget TOTAL_ANGLE]]]
        set minAngle [jshort [jint [expr {[jint $angle] - [expr {[jint [expr {[jint $increment] * $total}]] >> 1}]}]]]
        set next 0
        set weaponLayer {}
        for {set index 0} {[expr {$index < $total}]} {jpostincr index 1} {
            set weaponLayer [[my jget weaponLayerCircularStaticPool] getInstanceWeaponLayer [my getOwnerLayerInterface] [[my jget relativeRelationship] getX] [[my jget relativeRelationship] getY] 0 [jint [expr {$minAngle + $increment}]] [jint $otherAngle] $weaponProperties $scoreableInterface]
            $allbinaryLayerManager append $weaponLayer
            set next [jint [expr {$next + [jint $increment]}]]
        }
    }
}
jregisterclass {org.allbinary.game.part.weapon.ArcedMultiBeamWeaponPart} ::ArcedMultiBeamWeaponPart

namespace eval ::ArcedMultiBeamWeaponPart {
}


