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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointBase}

if {[info object isa class ::NoCacheWaypoint]} {
    oo::define ::NoCacheWaypoint superclass ::WaypointBase
} else {
oo::class create ::NoCacheWaypoint {
    superclass ::WaypointBase
}
}

oo::define ::NoCacheWaypoint {
    method initDefaults_NoCacheWaypoint {} {
        my variable ownerLayer
        set ownerLayer {}
    }
    method initFields_NoCacheWaypoint {} {
        
        return
    }
    
    constructor {ownerLayer sound} {
        my initDefaults_NoCacheWaypoint
        next $sound
        my jset ownerLayer $ownerLayer
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
    }
    

    method releaseCachedPaths {} {
    }
    

    method getPathsListFromCacheOnly {geographicMapCellPosition} {
        return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
    }
    

    method getPathsListRunnable {geographicMapCellPosition} {
        return [my createPaths $geographicMapCellPosition]
    }
    

    method getEndGeographicMapCellPosition {startGeographicMapCellPosition} {
        set endList [[my jget ownerLayer] getEndGeographicMapCellPositionList]
        set endGeographicMapCellPosition [[::BasicArrayListUtil::getInstance] getRandom $endList]
        if {[expr {$startGeographicMapCellPosition eq $endGeographicMapCellPosition}]} {
            for {set index [jint [expr {[$endList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set endGeographicMapCellPosition [$endList get $index]
                if {[expr {$startGeographicMapCellPosition ne $endGeographicMapCellPosition}]} {
                    break
                }
            }
        }
        return $endGeographicMapCellPosition
    }
    

    method createPaths {startGeographicMapCellPosition} {
        set endGeographicMapCellPosition [my getEndGeographicMapCellPosition $startGeographicMapCellPosition]
        if {[expr {$endGeographicMapCellPosition eq {}}]} {
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
        if {[expr {$startGeographicMapCellPosition eq $endGeographicMapCellPosition}]} {
            if {[[my jget ownerLayer] shouldHandleStartSameAsEnd]} {
                return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
            } else {
                ::error [jexception Exception [string cat "Start should not be End: " [jstr $endGeographicMapCellPosition]]]
            }
        }
        set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set raceTrackGeographicMap $geographicMapInterface
        set raceTrackGeographicMapCellTypeFactory [$raceTrackGeographicMap getGeographicMapCellTypeFactory]
        set customMapGenerator [$raceTrackGeographicMap getCustomMapGenerator]
        $customMapGenerator copyMapIntoCustomMap
        set customMapArray [$customMapGenerator getCustomMapArray]
        {*}[$customMapArray rowCommand [$startGeographicMapCellPosition getRow]] set [$startGeographicMapCellPosition getColumn] [$raceTrackGeographicMapCellTypeFactory getStartType]
        {*}[$customMapArray rowCommand [$endGeographicMapCellPosition getRow]] set [$endGeographicMapCellPosition getColumn] [$raceTrackGeographicMapCellTypeFactory getEndType]
        set pathFindingInfo [[::PathFindingInfoFactory::getInstance] getInstancePathFindingInfo $raceTrackGeographicMap $customMapArray]
        set list [[::PathGenerator::getInstance] getInstanceNoCache $geographicMapInterface $pathFindingInfo 2]
        if {[expr {[$list size] < 1}]} {
            ::error [jexception Exception "Path may have been cleared by clearing caching"]
        }
        return $list
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onBuildingEvent {event} {
    }
    

    method reset {} {
        [my getConnectedWaypointList] clear
    }
    

    method visit {unitLayer} {
        my variable ownerLayer
        if {[expr {[[$unitLayer getGroupInterface] get 0] != [[$ownerLayer getGroupInterface] get 0]}]} {
            return
        }
        set size [[my getConnectedWaypointList] size]
        if {[expr {$size > 0}]} {
            set unitWaypointBehavior [$unitLayer getWaypointBehavior]
            while {[expr {[[my getConnectedWaypointList] size] > 0}]} {
                set rtsLayer [[my getConnectedWaypointList] get 0]
                if {[$rtsLayer isDestroyed]} {
                    [my getConnectedWaypointList] remove $rtsLayer
                } else {
                    $unitLayer handleCost $ownerLayer
                    $unitWaypointBehavior insertWaypoint 0 $rtsLayer
                    break
                }
            }
        }
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.NoCacheWaypoint} ::NoCacheWaypoint {::BuildingEventListenerInterface}

namespace eval ::NoCacheWaypoint {
}


