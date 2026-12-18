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

if {[info object isa class ::WaypointBase]} {
    oo::define ::WaypointBase superclass ::JObject
} else {
oo::class create ::WaypointBase {
    superclass ::JObject
}
}

oo::define ::WaypointBase {
    method initDefaults_WaypointBase {} {
        my variable connectedWaypointList sound allBinaryGameLayerManagerP
        set connectedWaypointList {}
        set sound {}
        set allBinaryGameLayerManagerP {}
    }
    method initFields_WaypointBase {} {
        my jset connectedWaypointList [::BasicArrayListD new]
        
        my jset allBinaryGameLayerManagerP [::AllBinaryGameLayerManager::getNullInstance]
        return
    }
    
    constructor {sound} {
        my initDefaults_WaypointBase
        next
        my initFields_WaypointBase
        my jset sound $sound
    }
    

    method getSound {} {
        return [my jget sound]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my jset allBinaryGameLayerManagerP $allBinaryGameLayerManager
    }
    

    method getConnectedWaypointList {} {
        return [my jget connectedWaypointList]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method getPathFindingInfo {geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method getPathsList {geographicMapCellPosition pathFindingInfo multipassState} {
        ::error [jexception RuntimeException {}]
    }
    

    method getPathsListRunnable {geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method getPathsListFromCacheOnly {geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method visit {unitLayer} {
    }
    

    method reset {} {
    }
    

    method getType {} {
        return 0
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointBase} ::WaypointBase {::EventListenerInterface}

namespace eval ::WaypointBase {
    variable NULL_WAYPOINT_BASEValue {}
    variable NULL_WAYPOINT_BASESet 0
    proc staticGet_NULL_WAYPOINT_BASE {} {
        variable NULL_WAYPOINT_BASEValue
        variable NULL_WAYPOINT_BASESet
        if {!$NULL_WAYPOINT_BASESet} {
            set NULL_WAYPOINT_BASESet 1
            set NULL_WAYPOINT_BASEValue [::WaypointBase new [::NoSound::getInstance]]
        }
        return $NULL_WAYPOINT_BASEValue
    }
    proc staticSet_NULL_WAYPOINT_BASE {value} {
        variable NULL_WAYPOINT_BASEValue
        variable NULL_WAYPOINT_BASESet
        set NULL_WAYPOINT_BASESet 1
        set NULL_WAYPOINT_BASEValue $value
    }
}


