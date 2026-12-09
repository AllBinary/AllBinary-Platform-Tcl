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
        my jset logUtil {}
        my jset basicArrayListUtil {}
        my jset ownerLayer {}
        my jset endList {}
        my jset paths {}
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
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        if {[expr {[my jget paths] ne [[my jget basicArrayListUtil] jget NULL_ARRAY_OF_ARRAY]}]} {
            ::error [jexception RuntimeException {}]
        }
        my jset endList [[my jget ownerLayer] getEndGeographicMapCellPositionList]
        my jset paths [jarrayof [$tiledLayer getColumns] {jarray [$tiledLayer getRows] {}}]
        my clearPaths
    }
    

    method releaseCachedPaths {} {
        for {set columnIndex [[my jget paths] length]} {[expr {[jpreincr columnIndex -1] >= 0}]} {} {
            for {set rowIndex [[my jget paths] length]} {[expr {[jpreincr rowIndex -1] >= 0}]} {} {
                set pathsList [[[my jget paths] get $columnIndex] get $rowIndex]
                if {[expr {$pathsList ne [[my jget basicArrayListUtil] getImmutableInstance]}]} {
                    [::BasicGeographicMapExtractedPathsCacheFactory::getInstance] release $pathsList
                }
            }
        }
    }
    

    method getPathsListFromCacheOnly {geographicMapCellPosition} {
        return [[[my jget paths] get [$geographicMapCellPosition getColumn]] get [$geographicMapCellPosition getRow]]
    }
    

    method getPathsListRunnable {geographicMapCellPosition} {
        set pathsList [[[my jget paths] get [$geographicMapCellPosition getColumn]] get [$geographicMapCellPosition getRow]]
        if {[expr {$pathsList eq [[my jget basicArrayListUtil] getImmutableInstance]}]} {
            set pathsList [my createPaths $geographicMapCellPosition]
            [[my jget paths] get [$geographicMapCellPosition getColumn]] set [$geographicMapCellPosition getRow] $pathsList
        }
        return $pathsList
    }
    

    method getEndGeographicMapCellPosition {startGeographicMapCellPosition} {
        set endGeographicMapCellPosition [[my jget basicArrayListUtil] getRandom [my jget endList]]
        if {[expr {$startGeographicMapCellPosition eq $endGeographicMapCellPosition}]} {
            for {set index [jint [expr {[[my jget endList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set endGeographicMapCellPosition [[my jget endList] get $index]
                if {[expr {$startGeographicMapCellPosition ne $endGeographicMapCellPosition}]} {
                    break
                }
            }
        }
        return $endGeographicMapCellPosition
    }
    

    method createPaths {startGeographicMapCellPosition} {
        if {[expr {[[my jget endList] size] == 0}]} {
            return [[my jget basicArrayListUtil] getImmutableInstance]
        }
        set endGeographicMapCellPosition [my getEndGeographicMapCellPosition $startGeographicMapCellPosition]
        if {[expr {$endGeographicMapCellPosition eq {}}]} {
            return [[my jget basicArrayListUtil] getImmutableInstance]
        }
        if {[expr {$startGeographicMapCellPosition eq $endGeographicMapCellPosition}]} {
            if {[[my jget ownerLayer] shouldHandleStartSameAsEnd]} {
                return [[my jget basicArrayListUtil] getImmutableInstance]
            } else {
                ::error [jexception Exception [string cat "Start should not be End: " [jstr [[my jget endList] size]]]]
            }
        }
        set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set raceTrackGeographicMap $geographicMapInterface
        set raceTrackGeographicMapCellTypeFactory [$raceTrackGeographicMap getGeographicMapCellTypeFactory]
        set customMapGenerator [$raceTrackGeographicMap getCustomMapGenerator]
        $customMapGenerator copyMapIntoCustomMap
        set customMapArray [$customMapGenerator getCustomMapArray]
        [$customMapArray get [$startGeographicMapCellPosition getRow]] set [$startGeographicMapCellPosition getColumn] [$raceTrackGeographicMapCellTypeFactory getStartType]
        [$customMapArray get [$endGeographicMapCellPosition getRow]] set [$endGeographicMapCellPosition getColumn] [$raceTrackGeographicMapCellTypeFactory getEndType]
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
        for {set columnIndex [[my jget paths] length]} {[expr {[jpreincr columnIndex -1] >= 0}]} {} {
            for {set rowIndex [[my jget paths] length]} {[expr {[jpreincr rowIndex -1] >= 0}]} {} {
                [[my jget paths] get $columnIndex] set $rowIndex [[my jget basicArrayListUtil] getImmutableInstance]
            }
        }
    }
    

    method reset {} {
        [my getConnectedWaypointList] clear
        my releaseCachedPaths
    }
    

    method visit {unitLayer} {
        if {[expr {[[$unitLayer getGroupInterface] get 0] != [[[my jget ownerLayer] getGroupInterface] get 0]}]} {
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
                    $unitLayer handleCost [my jget ownerLayer]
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


