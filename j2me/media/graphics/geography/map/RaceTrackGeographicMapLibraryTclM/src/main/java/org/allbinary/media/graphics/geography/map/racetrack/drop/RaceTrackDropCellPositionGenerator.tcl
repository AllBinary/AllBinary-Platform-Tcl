#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.media.graphics.geography.map.racetrack.drop
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseDropCellPositionGenerator}

if {[info object isa class ::RaceTrackDropCellPositionGenerator]} {
    oo::define ::RaceTrackDropCellPositionGenerator superclass ::BaseDropCellPositionGenerator
} else {
oo::class create ::RaceTrackDropCellPositionGenerator {
    superclass ::BaseDropCellPositionGenerator
}
}

oo::define ::RaceTrackDropCellPositionGenerator {
    method initDefaults_RaceTrackDropCellPositionGenerator {} {
        my variable list timeDelayHelper STRAIGHTAWAY raceTrackGeographicMap raceTrackGeographicMapCellTypeFactory basicArrayListUtil
        set list {}
        set timeDelayHelper {}
        set STRAIGHTAWAY 0
        set raceTrackGeographicMap {}
        set raceTrackGeographicMapCellTypeFactory {}
        set basicArrayListUtil {}
    }
    method initFields_RaceTrackDropCellPositionGenerator {} {
        my jset list [::BasicArrayListD new]
        
        my jset STRAIGHTAWAY 4
        my jset raceTrackGeographicMap [::NullRaceTrackGeographicMap::staticGet_NULL_RACE_TRACK_GEOGRAPHIC_MAP]
        my jset raceTrackGeographicMapCellTypeFactory [::GeographicMapCellTypeFactory::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_RaceTrackDropCellPositionGenerator
        next
        my initFields_RaceTrackDropCellPositionGenerator
        my jset timeDelayHelper [::TimeDelayHelper new 10000]
    }
    

    method init {} {
        [my jget list] clear
    }
    

    method isDropAllowedAt {geographicMapCellPosition} {
        set raceTrackGeographicMapCellType [[my jget raceTrackGeographicMap] getCellTypeAt $geographicMapCellPosition]
        set raceTrackGeographicMapCellTypeFactory [my jget raceTrackGeographicMapCellTypeFactory]
        if {[expr {[expr {$raceTrackGeographicMapCellType eq [$raceTrackGeographicMapCellTypeFactory jget HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE]}] || [expr {$raceTrackGeographicMapCellType eq [$raceTrackGeographicMapCellTypeFactory jget VERTICAL_STRAIGHT_ROAD_CELL_TYPE]}]}]} {
            return true
        }
        return false
    }
    
    method update {args} {
        if {[llength $args] == 2} {
            lassign $args allBinaryGameLayerManager geographicMapInterface
        my variable list
        my init
        set baseRaceTrackGeographicMap $geographicMapInterface
        my jset raceTrackGeographicMap $baseRaceTrackGeographicMap
        my jset raceTrackGeographicMapCellTypeFactory [$baseRaceTrackGeographicMap getGeographicMapCellTypeFactory]
        set roadGeographicMapCellHistory [::RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance]
        set trackedList [$roadGeographicMapCellHistory getTracked]
        set geographicMapCellPosition {}
        set lastIndex [jint [expr {[$trackedList size] - 1}]]
        set total 0
        set ahead 0
        for {set index $lastIndex} {[expr {$index > 0}]} {jpostincr index -1} {
            set geographicMapCellPosition [$trackedList get $index]
            set total 0
            set ahead $index
            while {[my isDropAllowedAt [$trackedList get $ahead]]} {
                jpostincr total 1
                if {[expr {$total > [my jget STRAIGHTAWAY]}]} {
                    $list add $geographicMapCellPosition
                    break
                }
                jpostincr ahead 1
                if {[expr {$ahead > $lastIndex}]} {
                    break
                }
            }
        }
        set size [$list size]
        for {set index [jint [expr {$size - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            my drop $allBinaryGameLayerManager $index
        }
            return
        }
        return [next {*}$args]
    }
    

    method processTick {allBinaryLayerManager} {
        if {[[my jget timeDelayHelper] isTime [[::GameTickTimeDelayHelperFactory::getInstance] jget startTime]]} {
            set index [[my jget basicArrayListUtil] getRandomIndex [my jget list]]
            my drop $allBinaryLayerManager $index
        }
    }
    

    method drop {allBinaryLayerManager index} {
        ::error [jexception Exception [[::CommonStrings::getInstance] jget NOT_IMPLEMENTED]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator} ::RaceTrackDropCellPositionGenerator

namespace eval ::RaceTrackDropCellPositionGenerator {
}


