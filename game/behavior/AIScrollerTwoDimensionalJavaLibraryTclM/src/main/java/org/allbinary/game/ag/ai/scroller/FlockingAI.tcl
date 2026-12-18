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
# package org.allbinary.game.ag.ai.scroller
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicAI}

if {[info object isa class ::FlockingAI]} {
    oo::define ::FlockingAI superclass ::BasicAI
} else {
oo::class create ::FlockingAI {
    superclass ::BasicAI
}
}

oo::define ::FlockingAI {
    method initDefaults_FlockingAI {} {
        my variable allowedDistance
        set allowedDistance 0
    }
    method initFields_FlockingAI {} {
        
        return
    }
    
    constructor {hashtable ownerLayerInterface gameInput} {
        my initDefaults_FlockingAI
        next $ownerLayerInterface $gameInput
        set allowedDistance [$hashtable get [::BasePatrolAI::staticGet_MAX_DISTANCE]]
        my jset allowedDistance [junbox $allowedDistance intValue]
    }
    

    method processAI {allBinaryLayerManager} {
        my variable allowedDistance
        set maxDistance 0
        set farAllbinaryLayer [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        set groupLayerManagerListener [::GroupLayerManagerListener::getInstance]
        set list [$groupLayerManagerListener getList [[::BasicGroupFactory::getInstance] jget ENEMY]]
        set size [$list size]
        set allBinaryLayer {}
        set ownerLayerInterface {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set allBinaryLayer [$list get $index]
            if {[expr {[$allBinaryLayer getType] != [::WeaponLayer::getStaticType]}]} {
                set distance [my getXYDistance $allBinaryLayer]
                if {[expr {$distance > $maxDistance}]} {
                    set maxDistance $distance
                    set farAllbinaryLayer $allBinaryLayer
                    if {[expr {$distance > $allowedDistance}]} {
                        break
                    }
                }
            }
        }
        if {[expr {$maxDistance > $allowedDistance}]} {
            if {[expr {$farAllbinaryLayer ne [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]}]} {
                set ownerLayerInterface [my getOwnerLayerInterface]
                if {[expr {[$farAllbinaryLayer getXP] < [$ownerLayerInterface getXP]}]} {
                    my processKeyAI [::Canvas::staticGet_LEFT]
                } elseif {[expr {[$farAllbinaryLayer getXP] > [$ownerLayerInterface getXP]}]} {
                    my processKeyAI [::Canvas::staticGet_RIGHT]
                } elseif {[expr {[$farAllbinaryLayer getYP] > [$ownerLayerInterface getYP]}]} {
                    my processKeyAI [::Canvas::staticGet_UP]
                } elseif {[expr {[$farAllbinaryLayer getYP] < [$ownerLayerInterface getYP]}]} {
                    my processKeyAI [::Canvas::staticGet_DOWN]
                }
            }
        }
    }
    

    method getXYDistance {allBinaryLayer} {
        set ownerLayerInterface [my getOwnerLayerInterface]
        set xTotalDistance [jint [expr {[jint [expr {[$allBinaryLayer getXP] + [$allBinaryLayer getHalfWidth]}]] - [jint [expr {[$ownerLayerInterface getXP] + [$ownerLayerInterface getHalfWidth]}]]}]]
        set yTotalDistance [jint [expr {[jint [expr {[$allBinaryLayer getYP] + [$allBinaryLayer getHalfHeight]}]] - [jint [expr {[$ownerLayerInterface getYP] + [$ownerLayerInterface getHalfHeight]}]]}]]
        set mathUtil [::MathUtil::getInstance]
        set totalDistance [jint [expr {[$mathUtil abs $xTotalDistance] + [$mathUtil abs $yTotalDistance]}]]
        return $totalDistance
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.FlockingAI} ::FlockingAI

namespace eval ::FlockingAI {
}


