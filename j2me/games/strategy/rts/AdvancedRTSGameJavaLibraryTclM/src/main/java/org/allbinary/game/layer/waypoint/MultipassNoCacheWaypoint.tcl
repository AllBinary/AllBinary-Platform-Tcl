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

if {[info object isa class ::MultipassNoCacheWaypoint]} {
    oo::define ::MultipassNoCacheWaypoint superclass ::WaypointBase
} else {
oo::class create ::MultipassNoCacheWaypoint {
    superclass ::WaypointBase
}
}

oo::define ::MultipassNoCacheWaypoint {
    method initDefaults_MultipassNoCacheWaypoint {} {
        my variable logUtil ownerLayer
        set logUtil {}
        set ownerLayer {}
    }
    method initFields_MultipassNoCacheWaypoint {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {ownerLayer sound} {
        my initDefaults_MultipassNoCacheWaypoint
        next $sound
        my initFields_MultipassNoCacheWaypoint
        my jset ownerLayer $ownerLayer
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
    }
    

    method releaseCachedPaths {} {
    }
    

    method getPathFindingInfo {geographicMapCellPosition} {
        set startGeographicMapCellPosition $geographicMapCellPosition
        set endGeographicMapCellPosition [my getEndGeographicMapCellPosition $startGeographicMapCellPosition]
        if {[expr {$endGeographicMapCellPosition eq {}}]} {
            return [::PathFindingInfo::staticGet_NULL_PATH_FINDING_INFO]
        }
        if {[expr {$startGeographicMapCellPosition eq $endGeographicMapCellPosition}]} {
            if {[[my jget ownerLayer] shouldHandleStartSameAsEnd]} {
                return [::PathFindingInfo::staticGet_NULL_PATH_FINDING_INFO]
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
        return $pathFindingInfo
    }
    

    method getPathsList {geographicMapCellPosition pathFindingInfo multipassState} {
        my variable logUtil
        try {
            if {[expr {$pathFindingInfo eq {}}]} {
                $logUtil putF [string cat "pathFindingInfo: " [jstr $pathFindingInfo]] [self] "getPathsList"
                return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
            }
            set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
            set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
            set list [[::PathGenerator::getInstance] createN $geographicMapInterface $pathFindingInfo 2 $multipassState]
            if {[expr {[expr {$list ne {}}] && [expr {$list ne [[::BasicArrayListUtil::getInstance] getImmutableInstance]}]}]} {
                if {[expr {[$list size] < 1}]} {
                    ::error [jexception Exception "Path may have been cleared by clearing caching"]
                }
                return $list
            }
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "getPathsList" $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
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
jregisterclass {org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint} ::MultipassNoCacheWaypoint {::BuildingEventListenerInterface}

namespace eval ::MultipassNoCacheWaypoint {
}


