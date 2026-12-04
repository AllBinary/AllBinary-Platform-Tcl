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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointPathRunnableBase}

if {[info object isa class ::WaypointPathRunnable]} {
    oo::define ::WaypointPathRunnable superclass ::WaypointPathRunnableBase
} else {
oo::class create ::WaypointPathRunnable {
    superclass ::WaypointPathRunnableBase
}
}

oo::define ::WaypointPathRunnable {
    method initFields_WaypointPathRunnable {} {
        my jset logUtil {}
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    

    constructor {} {
        next
        my initFields_WaypointPathRunnable
    }
    

    method run {} {
        try {
            [[my jget pathFindingLayer] getWaypointRunnableLogHelper] start [my jget pathFindingLayer]
            set waypointBehavior [[my jget pathFindingLayer] getWaypointBehavior]
            set geographicMapCellPosition [[my jget pathFindingLayer] getCurrentGeographicMapCellPosition]
            if {[expr {$geographicMapCellPosition eq {}}]} {
                error [jexception Exception "Should never be running here"]
            }
            $waypointBehavior setWaypointPathsList [[[[my jget targetPathFindingLayer] getWaypointBehavior] getWaypoint] getPathsListRunnable $geographicMapCellPosition]
            [[my jget pathFindingLayer] getWaypointRunnableLogHelper] end [my jget pathFindingLayer]
            ::Thread::sleep [expr {15 + ([expr {[my jget priorityP] * 2}])}]
        } on error {e} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            my setRunning false
        }
    }
    

    method isDone {} {
        return true
    }
}

namespace eval ::WaypointPathRunnable {
}


