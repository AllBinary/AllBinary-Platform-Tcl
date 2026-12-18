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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasePatrolAI}

if {[info object isa class ::PacePatrolAI]} {
    oo::define ::PacePatrolAI superclass ::BasePatrolAI
} else {
oo::class create ::PacePatrolAI {
    superclass ::BasePatrolAI
}
}

oo::define ::PacePatrolAI {
    method initDefaults_PacePatrolAI {} {
        my variable trackingList firingDistance isFollowLimitedByTerrain
        set trackingList {}
        set firingDistance 0
        set isFollowLimitedByTerrain false
    }
    method initFields_PacePatrolAI {} {
        
        
        my jset isFollowLimitedByTerrain false
        return
    }
    
    constructor {hashtable ownerLayerInterface gameInput} {
        my initDefaults_PacePatrolAI
        next $hashtable $ownerLayerInterface $gameInput
        my initFields_PacePatrolAI
        [::TrackingEventHandler::getInstance] addListenerInterface [self]
        my jset trackingList [::BasicArrayListD new]
    }
    

    method processAI {allBinaryLayerManager} {
        my variable isFollowLimitedByTerrain
        my update
        set direction [my setFiringDirectionForTargetIfInRange]
        set directionFactory [::DirectionFactory::getInstance]
        if {[expr {$direction eq [$directionFactory jget LEFT]}]} {
            if {[expr {[expr {[my jget lastKeyDirection] != [my jget keyDirection]}] || [expr {!$isFollowLimitedByTerrain}]}]} {
                my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_LEFT]
            }
            my jset keyDirection [::Canvas::staticGet_LEFT]
            my jset lastKeyDirection [my jget keyDirection]
            my jset xTotalDistance 0
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM1]
        } elseif {[expr {$direction eq [$directionFactory jget RIGHT]}]} {
            if {[expr {[expr {[my jget lastKeyDirection] != [my jget keyDirection]}] || [expr {!$isFollowLimitedByTerrain}]}]} {
                my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_RIGHT]
            }
            my jset keyDirection [::Canvas::staticGet_RIGHT]
            my jset lastKeyDirection [my jget keyDirection]
            my jset xTotalDistance 0
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM1]
        } else {
            my [jsupermethod [self class] processKeyAI] [my jget keyDirection]
        }
    }
    

    method setFiringDirectionForTargetIfInRange {} {
        my variable trackingList
        set directionFactory [::DirectionFactory::getInstance]
        set ownerLayerInterface [my getOwnerLayerInterface]
        set direction [$directionFactory jget NOT_BORDERED_WITH]
        set lastTrackingEvent {}
        set lastTrackingLayerInterface {}
        set directionCompositeInterface {}
        set size [$trackingList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set lastTrackingEvent [$trackingList get 0]
            set lastTrackingLayerInterface [$lastTrackingEvent getLayerInterface]
            set x [$lastTrackingLayerInterface getXP]
            set y [$lastTrackingLayerInterface getYP]
            set yDistance [jint [expr {[jint [expr {[$ownerLayerInterface getYP] - $y}]] - [$ownerLayerInterface getHeight]}]]
            set xDistance [jint [expr {[jint [expr {[$ownerLayerInterface getXP] - $x}]] - [$ownerLayerInterface getWidth]}]]
            set absXDistance [expr {abs($xDistance)}]
            set absYDistance [expr {abs($yDistance)}]
            if {[expr {$absYDistance <= 100}]} {
                if {[expr {$absXDistance < [jdiv [my getFiringDistance] 2]}]} {
                    set directionCompositeInterface [my getOwnerLayerInterface]
                    if {[expr {[expr {$xDistance < 0}] && [expr {[$directionCompositeInterface getDirection] == [$directionFactory jget RIGHT]}]}]} {
                        set direction [$directionFactory jget RIGHT]
                    } elseif {[expr {[expr {$xDistance > 0}] && [expr {[$directionCompositeInterface getDirection] == [$directionFactory jget LEFT]}]}]} {
                        set direction [$directionFactory jget LEFT]
                    }
                }
            }
        }
        return $direction
    }
    

    method disable {} {
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onMovement {trackingEvent} {
        my variable trackingList
        $trackingList clear
        $trackingList add $trackingEvent
    }
    

    method getFiringDistance {} {
        return [my jget firingDistance]
    }
    

    method setFiringDistance {firingDistance} {
        my jset firingDistance $firingDistance
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.PacePatrolAI} ::PacePatrolAI {::TrackingEventListenerInterface}

namespace eval ::PacePatrolAI {
}


