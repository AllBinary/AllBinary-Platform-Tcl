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

if {[info object isa class ::EmptyRaceRaceTrackGeographicMapCellTypeFactory]} {
    oo::define ::EmptyRaceRaceTrackGeographicMapCellTypeFactory superclass ::RaceTrackGeographicMapCellTypeFactory
} else {
oo::class create ::EmptyRaceRaceTrackGeographicMapCellTypeFactory {
    superclass ::RaceTrackGeographicMapCellTypeFactory
}
}

oo::define ::EmptyRaceRaceTrackGeographicMapCellTypeFactory {
    method initDefaults_EmptyRaceRaceTrackGeographicMapCellTypeFactory {} {
    }
    method initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_EmptyRaceRaceTrackGeographicMapCellTypeFactory
        next
        my initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory
        set commonStrings [::CommonStrings::getInstance]
        my jset EMPTY_CELL_TYPE [::RaceTrackGeographicMapCellType new [$commonStrings jget EMPTY] 0 [[::PathFindingNodeCostInfoData::getInstance] jget MAX_NODE_COST] 1]
        my jset EASY_CELL_TYPE [::RaceTrackGeographicMapCellType new "Easy" 19 1 0]
        my jset FINISH_LINE_ROAD_CELL_TYPE [my jget DEFAULT_FINISH_LINE_ROAD_CELL_TYPE]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory} ::EmptyRaceRaceTrackGeographicMapCellTypeFactory

namespace eval ::EmptyRaceRaceTrackGeographicMapCellTypeFactory {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::EmptyRaceRaceTrackGeographicMapCellTypeFactory new]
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
        return [::EmptyRaceRaceTrackGeographicMapCellTypeFactory::staticGet_instanceC]
    }
}


