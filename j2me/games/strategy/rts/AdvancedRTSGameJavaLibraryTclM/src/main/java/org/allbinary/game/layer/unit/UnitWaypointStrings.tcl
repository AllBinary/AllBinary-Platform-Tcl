# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.unit

if {[info object isa class ::UnitWaypointStrings]} {
    oo::define ::UnitWaypointStrings superclass ::JObject
} else {
oo::class create ::UnitWaypointStrings {
    superclass ::JObject
}
}

oo::define ::UnitWaypointStrings {
    method initDefaults_UnitWaypointStrings {} {
        my jset PATHING {}
        my jset WANDERING {}
        my jset THINKING {}
        my jset THINKING_ABOUT_TARGET {}
        my jset TARGET {}
        my jset KILL {}
        my jset STOP {}
        my jset WAYPOINT_DESTROYED_SHORT {}
        my jset WAYPOINT_DESTROYED {}
        my jset ALL_VISITED_SHORT {}
        my jset ALL_VISITED {}
        my jset ALREADY_THERE_SHORT {}
        my jset ALREADY_THERE {}
        my jset NEXT_PATH_NODE {}
        my jset _ALL_VISITED_SHORT {}
        my jset _ALREADY_THERE_SHORT {}
        my jset VISITED_MOST_OF_THE_PATH {}
        my jset RETURNING_AS_WAYPOINT_PATH_LIST {}
    }
    method initFields_UnitWaypointStrings {} {
        my jset PATHING "Pathing"
        my jset WANDERING "Order?"
        my jset THINKING "Thinking"
        my jset THINKING_ABOUT_TARGET "Hmmm"
        my jset TARGET "Target"
        my jset KILL "Kill!"
        my jset STOP "Stop"
        my jset WAYPOINT_DESTROYED_SHORT "Uh Oh"
        my jset WAYPOINT_DESTROYED "Waypoint Destroyed"
        my jset ALL_VISITED_SHORT "Arrived"
        my jset ALL_VISITED "All Visited"
        my jset ALREADY_THERE_SHORT "Again?"
        my jset ALREADY_THERE "Already There"
        my jset NEXT_PATH_NODE [string cat [[::CommonLabels::getInstance] jget NEXT] " Path Node"]
        my jset _ALL_VISITED_SHORT " Arrived"
        my jset _ALREADY_THERE_SHORT " Again?"
        my jset VISITED_MOST_OF_THE_PATH " visited most of the path"
        my jset RETURNING_AS_WAYPOINT_PATH_LIST " returning as waypointPathsList was runningWaypointPathList"
        return
    }

    constructor {} {
        my initDefaults_UnitWaypointStrings
        next
        my initFields_UnitWaypointStrings
    }
    
}
jregisterclass {org.allbinary.game.layer.unit.UnitWaypointStrings} ::UnitWaypointStrings

namespace eval ::UnitWaypointStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::UnitWaypointStrings new]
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
        return [::UnitWaypointStrings::staticGet_instance]
    }
}


