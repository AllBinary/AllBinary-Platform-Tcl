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

if {[info object isa class ::RaceTrackGeographicMapCellTypes]} {
    oo::define ::RaceTrackGeographicMapCellTypes superclass ::JObject
} else {
oo::class create ::RaceTrackGeographicMapCellTypes {
    superclass ::JObject
}
}

oo::define ::RaceTrackGeographicMapCellTypes {
    method initDefaults_RaceTrackGeographicMapCellTypes {} {
        my jset BOTTOM_LEFT_TURN_ROAD_CELL_TYPE {}
        my jset BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE {}
        my jset TOP_LEFT_TURN_ROAD_CELL_TYPE {}
        my jset TOP_RIGHT_TURN_ROAD_CELL_TYPE {}
        my jset HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE {}
        my jset VERTICAL_STRAIGHT_ROAD_CELL_TYPE {}
        my jset START_LINE_ROAD_CELL_TYPE {}
        my jset DEFAULT_FINISH_LINE_ROAD_CELL_TYPE {}
    }
    method initFields_RaceTrackGeographicMapCellTypes {} {
        
        
        
        
        
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_RaceTrackGeographicMapCellTypes
        next
        my initFields_RaceTrackGeographicMapCellTypes
        my jset BOTTOM_LEFT_TURN_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Bottom Left Turn" 1 1 0]
        my jset BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Bottom Right Turn" 2 1 0]
        my jset TOP_LEFT_TURN_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Top Left Turn" 3 1 0]
        my jset TOP_RIGHT_TURN_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Top Right Turne" 4 1 0]
        my jset HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Horizontal Straight" 5 1 0]
        my jset VERTICAL_STRAIGHT_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Vertical Straight" 6 1 0]
        my jset START_LINE_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Start Line" 7 1 0]
        my jset DEFAULT_FINISH_LINE_ROAD_CELL_TYPE [::RaceTrackGeographicMapCellType new "Finish Line" 8 1 0]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes} ::RaceTrackGeographicMapCellTypes

namespace eval ::RaceTrackGeographicMapCellTypes {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::RaceTrackGeographicMapCellTypes new]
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
        return [::RaceTrackGeographicMapCellTypes::staticGet_instance]
    }
}


