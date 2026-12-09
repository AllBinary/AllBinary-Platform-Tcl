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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RaceTrackGeographicMapCellTypeFactory}

if {[info object isa class ::CloseLoopRaceTrackGeographicMapCellTypeFactory]} {
    oo::define ::CloseLoopRaceTrackGeographicMapCellTypeFactory superclass ::RaceTrackGeographicMapCellTypeFactory
} else {
oo::class create ::CloseLoopRaceTrackGeographicMapCellTypeFactory {
    superclass ::RaceTrackGeographicMapCellTypeFactory
}
}

oo::define ::CloseLoopRaceTrackGeographicMapCellTypeFactory {
    method initDefaults_CloseLoopRaceTrackGeographicMapCellTypeFactory {} {
    }
    method initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_CloseLoopRaceTrackGeographicMapCellTypeFactory
        next
        my initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory
        my jset EMPTY_CELL_TYPE [[::EmptyRaceRaceTrackGeographicMapCellTypeFactory::getInstance] jget EMPTY_CELL_TYPE]
        my jset EASY_CELL_TYPE [my jget EMPTY_CELL_TYPE]
        my jset FINISH_LINE_ROAD_CELL_TYPE [my jget START_LINE_ROAD_CELL_TYPE]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.CloseLoopRaceTrackGeographicMapCellTypeFactory} ::CloseLoopRaceTrackGeographicMapCellTypeFactory

namespace eval ::CloseLoopRaceTrackGeographicMapCellTypeFactory {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::CloseLoopRaceTrackGeographicMapCellTypeFactory new]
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
        return [::CloseLoopRaceTrackGeographicMapCellTypeFactory::staticGet_instanceC]
    }
}


