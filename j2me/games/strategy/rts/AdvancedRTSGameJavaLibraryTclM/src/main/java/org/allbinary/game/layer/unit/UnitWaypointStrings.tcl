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
        my variable PATHING WANDERING THINKING THINKING_ABOUT_TARGET TARGET KILL STOP WAYPOINT_DESTROYED_SHORT WAYPOINT_DESTROYED ALL_VISITED_SHORT ALL_VISITED ALREADY_THERE_SHORT ALREADY_THERE NEXT_PATH_NODE _ALL_VISITED_SHORT _ALREADY_THERE_SHORT VISITED_MOST_OF_THE_PATH RETURNING_AS_WAYPOINT_PATH_LIST
        set PATHING {}
        set WANDERING {}
        set THINKING {}
        set THINKING_ABOUT_TARGET {}
        set TARGET {}
        set KILL {}
        set STOP {}
        set WAYPOINT_DESTROYED_SHORT {}
        set WAYPOINT_DESTROYED {}
        set ALL_VISITED_SHORT {}
        set ALL_VISITED {}
        set ALREADY_THERE_SHORT {}
        set ALREADY_THERE {}
        set NEXT_PATH_NODE {}
        set _ALL_VISITED_SHORT {}
        set _ALREADY_THERE_SHORT {}
        set VISITED_MOST_OF_THE_PATH {}
        set RETURNING_AS_WAYPOINT_PATH_LIST {}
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


