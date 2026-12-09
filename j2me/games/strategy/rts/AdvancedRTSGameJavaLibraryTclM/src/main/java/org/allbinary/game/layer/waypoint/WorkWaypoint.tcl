# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Waypoint}

if {[info object isa class ::WorkWaypoint]} {
    oo::define ::WorkWaypoint superclass ::Waypoint
} else {
oo::class create ::WorkWaypoint {
    superclass ::Waypoint
}
}

oo::define ::WorkWaypoint {
    method initDefaults_WorkWaypoint {} {
    }
    method initFields_WorkWaypoint {} {
        return
    }
    
    constructor {ownerLayer} {
        my initDefaults_WorkWaypoint
        next $ownerLayer [::WorkSound::getInstance]
        my initFields_WorkWaypoint
    }
    
    method visit {args} {
        if {[llength $args] == 1 && [joverload $args {UnitLayer}]} {
            lassign $args unitLayer
        if {[expr {[[$unitLayer getGroupInterface] get 0] != [[[my jget ownerLayer] getGroupInterface] get 0]}]} {
            return
        }
        set size [[my getConnectedWaypointList] size]
        if {[expr {$size > 0}]} {
            set occupyList [[[my jget ownerLayer] getGeographicMapCellPositionArea] getOccupyingGeographicMapCellPositionList]
            set outOfResources true
            set geologicalGeographicMapCellPosition {}
            set geologicalResource {}
            for {set index [$occupyList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
                set geologicalGeographicMapCellPosition [$occupyList get $index]
                set geologicalResource [$geologicalGeographicMapCellPosition getGeologicalResource]
                if {[expr {[$geologicalResource getTotal] >= 1}]} {
                    set outOfResources false
                    set maxResourceLoad [jint [$unitLayer getMaxResourceLoad]]
                    $geologicalResource remove $maxResourceLoad
                    $unitLayer setLoad $maxResourceLoad
                }
            }
            set waypointInfoHudPaintable [[my jget ownerLayer] getHudPaintable]
            if {[expr {[my jget ownerLayer] == [$waypointInfoHudPaintable getRtsLayer]}]} {
                $waypointInfoHudPaintable updateSelectionInfo
            }
            if {[expr {!$outOfResources}]} {
                set unitWaypointBehavior [$unitLayer getWaypointBehavior]
                set rtsLayer {}
                while {[expr {[[my getConnectedWaypointList] size] > 0}]} {
                    set rtsLayer [[my getConnectedWaypointList] get 0]
                    if {[$rtsLayer isDestroyed]} {
                        [my getConnectedWaypointList] remove $rtsLayer
                    } else {
                        $unitWaypointBehavior insertWaypoint 0 $rtsLayer
                        break
                    }
                }
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method getType {} {
        return 2
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WorkWaypoint} ::WorkWaypoint

namespace eval ::WorkWaypoint {
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue [[::SmallIntegerSingletonFactory::getInstance] getAt 25]
        }
        return $IDValue
    }
    proc staticSet_ID {value} {
        variable IDValue
        variable IDSet
        set IDSet 1
        set IDValue $value
    }
}


