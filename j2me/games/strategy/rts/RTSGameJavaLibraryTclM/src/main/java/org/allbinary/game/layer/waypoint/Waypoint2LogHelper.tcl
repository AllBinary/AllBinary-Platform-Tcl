# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer.waypoint

if {[info object isa class ::Waypoint2LogHelper]} {
    oo::define ::Waypoint2LogHelper superclass ::JObject
} else {
oo::class create ::Waypoint2LogHelper {
    superclass ::JObject
}
}

oo::define ::Waypoint2LogHelper {
    method initDefaults_Waypoint2LogHelper {} {
    }
    method initFields_Waypoint2LogHelper {} {
        return
    }

    constructor {} {
        my initDefaults_Waypoint2LogHelper
        next
        my initFields_Waypoint2LogHelper
    }
    
    

    method initRange {associatedAdvancedRTSGameLayer closeRange sensorRange} {
    }
    

    method processPossibleTarget {associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed} {
    }
    

    method processSetTarget {associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance} {
    }
    

    method processPossibleTargetCloser {associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance} {
    }
    

    method setTarget {associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance} {
    }
    

    method setTargetPath {associatedAdvancedRTSGameLayer} {
    }
    

    method setTargetPathIgnoreNewPath {associatedAdvancedRTSGameLayer unitWaypointBehavior2} {
    }
    

    method processWaypoint {associatedAdvancedRTSGameLayer unitWaypointBehavior2 targetLayer size} {
    }
    

    method processWaypointTracked {associatedAdvancedRTSGameLayer unitWaypointBehavior2} {
    }
    

    method processWaypointTrackedVisit {associatedAdvancedRTSGameLayer geographicMapCellPosition} {
    }
    

    method processWaypointTrackedWithoutProgress {associatedAdvancedRTSGameLayer reason} {
    }
    

    method wander {associatedAdvancedRTSGameLayer} {
    }
    

    method targetDestroyed {associatedAdvancedRTSGameLayer} {
    }
    

    method processTargeting {associatedAdvancedRTSGameLayer dx dy} {
    }
    

    method processTargetingNonWayPoint {associatedAdvancedRTSGameLayer dx dy} {
    }
    

    method removeWaypoint {associatedAdvancedRTSGameLayer unitWaypointBehavior2 waypointLayer reason} {
    }
    

    method removeWaypointList {associatedAdvancedRTSGameLayer unitWaypointBehavior2 list} {
    }
    

    method removeWaypointClear {associatedAdvancedRTSGameLayer} {
    }
    

    method clearTarget {associatedAdvancedRTSGameLayer} {
    }
    

    method addWaypointFromUser {associatedAdvancedRTSGameLayer advancedRTSGameLayer} {
    }
    

    method targetMovedSoRetarget {associatedAdvancedRTSGameLayer} {
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.Waypoint2LogHelper} ::Waypoint2LogHelper

namespace eval ::Waypoint2LogHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::Waypoint2LogHelper new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::Waypoint2LogHelper::staticGet_instance]
    }
}


