# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::WaypointBehaviorBase]} {
    oo::define ::WaypointBehaviorBase superclass ::JObject
} else {
oo::class create ::WaypointBehaviorBase {
    superclass ::JObject
}
}

oo::define ::WaypointBehaviorBase {
    method initDefaults_WaypointBehaviorBase {} {
        my variable ownedWaypointList waypointOverridesAttacking waypoint steeringVisitorList
        set ownedWaypointList {}
        set waypointOverridesAttacking false
        set waypoint {}
        set steeringVisitorList {}
    }
    method initFields_WaypointBehaviorBase {} {
        
        my jset waypointOverridesAttacking true
        my jset waypoint [::WaypointBase::staticGet_NULL_WAYPOINT_BASE]
        my jset steeringVisitorList [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_WaypointBehaviorBase
        next
        my initFields_WaypointBehaviorBase
        my jset ownedWaypointList [::BasicArrayListS new 1]
    }
    

    method getName {} {
        return [jclassname [self]]
    }
    

    method isRunning {} {
        return false
    }
    

    method processTick {allBinaryLayerManager} {
    }
    

    method getOwnedWaypointList {} {
        return [my jget ownedWaypointList]
    }
    

    method getWaypoint {} {
        return [my jget waypoint]
    }
    

    method setWaypoint {waypoint} {
        my jset waypoint $waypoint
    }
    

    method getSteeringVisitorList {} {
        return [my jget steeringVisitorList]
    }
    

    method getMovementLogicAsString {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isWaypointListEmptyOrOnlyTargets {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isInSensorRange {layerInterface targetDistance} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCurrentTargetLayerInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCurrentTargetingStateString {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isTrackingWaypoint {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCurrentPathGeographicMapCellPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCurrentGeographicMapCellHistory {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isWaypointOverridesAttacking {} {
        return [my jget waypointOverridesAttacking]
    }
    

    method getNextUnvisitedPathGeographicMapCellPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method needToMove {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setWaypointPathsList {waypointPathsList} {
        ::error [jexception RuntimeException {}]
    }
    

    method getWaypointPathsList {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setTarget {layerInterface} {
        ::error [jexception RuntimeException {}]
    }
    

    method setTargetWithDistance {layerInterface anotherTargetDistance} {
        ::error [jexception RuntimeException {}]
    }
    

    method clearTarget {} {
        ::error [jexception RuntimeException {}]
    }
    

    method updatePathOnTargetMove {reason} {
    }
}
jregisterclass {org.allbinary.game.layer.WaypointBehaviorBase} ::WaypointBehaviorBase {::TickableInterface}

namespace eval ::WaypointBehaviorBase {
}


