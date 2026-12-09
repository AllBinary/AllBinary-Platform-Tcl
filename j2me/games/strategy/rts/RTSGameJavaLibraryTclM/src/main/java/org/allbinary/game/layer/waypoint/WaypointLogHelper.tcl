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

if {[info object isa class ::WaypointLogHelper]} {
    oo::define ::WaypointLogHelper superclass ::JObject
} else {
oo::class create ::WaypointLogHelper {
    superclass ::JObject
}
}

oo::define ::WaypointLogHelper {
    method initDefaults_WaypointLogHelper {} {
    }
    method initFields_WaypointLogHelper {} {
        return
    }

    constructor {} {
        my initDefaults_WaypointLogHelper
        next
        my initFields_WaypointLogHelper
    }
    
    

    method onWaypointEvent {associatedAdvancedRTSGameLayer advancedRTSGameLayer} {
    }
    

    method addWaypointFromBuilding {associatedAdvancedRTSGameLayer advancedRTSGameLayer} {
    }
    

    method addWaypointFromBuildingList {associatedAdvancedRTSGameLayer advancedRTSGameLayer list} {
    }
    

    method insertWaypoint {associatedAdvancedRTSGameLayer index rtsLayer waypointName} {
    }
    

    method insertWaypointList {associatedAdvancedRTSGameLayer index rtsLayer waypointName list} {
    }
    

    method setRandomGeographicMapCellHistoryList {associatedAdvancedRTSGameLayer pathsList} {
    }
    

    method moveAwayFromBuilding {associatedAdvancedRTSGameLayer} {
    }
    

    method needToMove {associatedAdvancedRTSGameLayer unitWaypointBehavior} {
    }
    

    method setRandomGeographicMapCellHistory {associatedAdvancedRTSGameLayer} {
    }
    

    method setCurrentPathGeographicMapCellPosition {associatedAdvancedRTSGameLayer existingCurrentPathGeographicMapCellPosition currentPathGeographicMapCellPosition} {
    }
    

    method setNextUnvisitedPathGeographicMapCellPosition {associatedAdvancedRTSGameLayer existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition} {
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointLogHelper} ::WaypointLogHelper

namespace eval ::WaypointLogHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WaypointLogHelper new]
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
        return [::WaypointLogHelper::staticGet_instance]
    }
}


