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
# package org.allbinary.media.graphics.geography.map.racetrack
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellTypeFactory}

if {[info object isa class ::RaceTrackGeographicMapCellTypeFactory]} {
    oo::define ::RaceTrackGeographicMapCellTypeFactory superclass ::GeographicMapCellTypeFactory
} else {
oo::class create ::RaceTrackGeographicMapCellTypeFactory {
    superclass ::GeographicMapCellTypeFactory
}
}

oo::define ::RaceTrackGeographicMapCellTypeFactory {
    method initDefaults_RaceTrackGeographicMapCellTypeFactory {} {
        my variable EMPTY_CELL_TYPE EASY_CELL_TYPE BOTTOM_LEFT_TURN_ROAD_CELL_TYPE BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE TOP_LEFT_TURN_ROAD_CELL_TYPE TOP_RIGHT_TURN_ROAD_CELL_TYPE HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE VERTICAL_STRAIGHT_ROAD_CELL_TYPE START_LINE_ROAD_CELL_TYPE DEFAULT_FINISH_LINE_ROAD_CELL_TYPE FINISH_LINE_ROAD_CELL_TYPE
        set EMPTY_CELL_TYPE {}
        set EASY_CELL_TYPE {}
        set BOTTOM_LEFT_TURN_ROAD_CELL_TYPE {}
        set BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE {}
        set TOP_LEFT_TURN_ROAD_CELL_TYPE {}
        set TOP_RIGHT_TURN_ROAD_CELL_TYPE {}
        set HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE {}
        set VERTICAL_STRAIGHT_ROAD_CELL_TYPE {}
        set START_LINE_ROAD_CELL_TYPE {}
        set DEFAULT_FINISH_LINE_ROAD_CELL_TYPE {}
        set FINISH_LINE_ROAD_CELL_TYPE {}
    }
    method initFields_RaceTrackGeographicMapCellTypeFactory {} {
        my jset EMPTY_CELL_TYPE [::GeographicMapCellType new 0 [expr {-1}]]
        my jset EASY_CELL_TYPE [my jget EMPTY_CELL_TYPE]
        
        
        
        
        
        
        
        
        my jset FINISH_LINE_ROAD_CELL_TYPE [::GeographicMapCellType::staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE]
        return
    }
    
    
    constructor {} {
        my initDefaults_RaceTrackGeographicMapCellTypeFactory
        next
        my initFields_RaceTrackGeographicMapCellTypeFactory
        set raceTrackGeographicMapCellTypes [::RaceTrackGeographicMapCellTypes::getInstance]
        my jset BOTTOM_LEFT_TURN_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget BOTTOM_LEFT_TURN_ROAD_CELL_TYPE]
        my jset BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE]
        my jset TOP_LEFT_TURN_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget TOP_LEFT_TURN_ROAD_CELL_TYPE]
        my jset TOP_RIGHT_TURN_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget TOP_RIGHT_TURN_ROAD_CELL_TYPE]
        my jset HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE]
        my jset VERTICAL_STRAIGHT_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget VERTICAL_STRAIGHT_ROAD_CELL_TYPE]
        my jset START_LINE_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget START_LINE_ROAD_CELL_TYPE]
        my jset DEFAULT_FINISH_LINE_ROAD_CELL_TYPE [$raceTrackGeographicMapCellTypes jget DEFAULT_FINISH_LINE_ROAD_CELL_TYPE]
    }
    

    method getStartType {} {
        return [[my jget START_LINE_ROAD_CELL_TYPE] getType]
    }
    

    method getEndType {} {
        return [[my jget FINISH_LINE_ROAD_CELL_TYPE] getType]
    }
    

    method getEmptyType {} {
        return [[my jget EMPTY_CELL_TYPE] getType]
    }
    

    method isPath {cellType} {
        if {[expr {[expr {$cellType ne [my jget EMPTY_CELL_TYPE]}] && [expr {$cellType ne [my jget EASY_CELL_TYPE]}]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory} ::RaceTrackGeographicMapCellTypeFactory

namespace eval ::RaceTrackGeographicMapCellTypeFactory {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::RaceTrackGeographicMapCellTypeFactory new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::RaceTrackGeographicMapCellTypeFactory::staticGet_instanceC]
    }
}


