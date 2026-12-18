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

if {[info object isa class ::Waypoint]} {
    oo::define ::Waypoint superclass ::WaypointBase
} else {
oo::class create ::Waypoint {
    superclass ::WaypointBase
}
}

oo::define ::Waypoint {
    method initDefaults_Waypoint {} {
        my variable logUtil basicArrayListUtil ownerLayer endList paths
        set logUtil {}
        set basicArrayListUtil {}
        set ownerLayer {}
        set endList {}
        set paths {}
    }
    method initFields_Waypoint {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        
        my jset endList [[my jget basicArrayListUtil] getImmutableInstance]
        my jset paths [[my jget basicArrayListUtil] jget NULL_ARRAY_OF_ARRAY]
        return
    }
    
    constructor {ownerLayer sound} {
        my initDefaults_Waypoint
        next $sound
        my initFields_Waypoint
        my jset ownerLayer $ownerLayer
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my variable paths
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        if {[expr {$paths ne [[my jget basicArrayListUtil] jget NULL_ARRAY_OF_ARRAY]}]} {
            ::error [jexception RuntimeException {}]
        }
        my jset endList [[my jget ownerLayer] getEndGeographicMapCellPositionList]
        my jset paths [jarrayof [$tiledLayer getColumns] {jarray [$tiledLayer getRows] {}}]
        my clearPaths
    }
    

    method releaseCachedPaths {} {
        my variable paths
        for {set columnIndex [$paths length]} {[expr {[jpreincr columnIndex -1] >= 0}]} {} {
            for {set rowIndex [$paths length]} {[expr {[jpreincr rowIndex -1] >= 0}]} {} {
                set pathsList [{*}[$paths rowCommand $columnIndex] get $rowIndex]
                if {[expr {$pathsList ne [[my jget basicArrayListUtil] getImmutableInstance]}]} {
                    [::BasicGeographicMapExtractedPathsCacheFactory::getInstance] release $pathsList
                }
            }
        }
    }
    

    method getPathsListFromCacheOnly {geographicMapCellPosition} {
        return [{*}[[my jget paths] rowCommand [$geographicMapCellPosition getColumn]] get [$geographicMapCellPosition getRow]]
    }
    

    method getPathsListRunnable {geographicMapCellPosition} {
        my variable paths
        set pathsList [{*}[$paths rowCommand [$geographicMapCellPosition getColumn]] get [$geographicMapCellPosition getRow]]
        if {[expr {$pathsList eq [[my jget basicArrayListUtil] getImmutableInstance]}]} {
            set pathsList [my createPaths $geographicMapCellPosition]
            {*}[$paths rowCommand [$geographicMapCellPosition getColumn]] set [$geographicMapCellPosition getRow] $pathsList
        }
        return $pathsList
    }
    

    method getEndGeographicMapCellPosition {startGeographicMapCellPosition} {
        my variable endList
        set endGeographicMapCellPosition [[my jget basicArrayListUtil] getRandom $endList]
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
        my variable basicArrayListUtil endList
        if {[expr {[$endList size] == 0}]} {
            return [$basicArrayListUtil getImmutableInstance]
        }
        set endGeographicMapCellPosition [my getEndGeographicMapCellPosition $startGeographicMapCellPosition]
        if {[expr {$endGeographicMapCellPosition eq {}}]} {
            return [$basicArrayListUtil getImmutableInstance]
        }
        if {[expr {$startGeographicMapCellPosition eq $endGeographicMapCellPosition}]} {
            if {[[my jget ownerLayer] shouldHandleStartSameAsEnd]} {
                return [$basicArrayListUtil getImmutableInstance]
            } else {
                ::error [jexception Exception [string cat "Start should not be End: " [jstr [$endList size]]]]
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
        my clearPaths
    }
    

    method clearPaths {} {
        my variable paths
        for {set columnIndex [$paths length]} {[expr {[jpreincr columnIndex -1] >= 0}]} {} {
            for {set rowIndex [$paths length]} {[expr {[jpreincr rowIndex -1] >= 0}]} {} {
                {*}[$paths rowCommand $columnIndex] set $rowIndex [[my jget basicArrayListUtil] getImmutableInstance]
            }
        }
    }
    

    method reset {} {
        [my getConnectedWaypointList] clear
        my releaseCachedPaths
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
jregisterclass {org.allbinary.game.layer.waypoint.Waypoint} ::Waypoint {::BuildingEventListenerInterface}

namespace eval ::Waypoint {
}


