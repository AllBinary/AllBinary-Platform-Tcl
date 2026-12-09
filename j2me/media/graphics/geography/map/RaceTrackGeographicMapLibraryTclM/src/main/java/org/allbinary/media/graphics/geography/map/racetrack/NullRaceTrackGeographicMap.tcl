# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::NullRaceTrackGeographicMap]} {
    oo::define ::NullRaceTrackGeographicMap superclass ::JObject
} else {
oo::class create ::NullRaceTrackGeographicMap {
    superclass ::JObject
}
}

oo::define ::NullRaceTrackGeographicMap {
    method initDefaults_NullRaceTrackGeographicMap {} {
    }
    method initFields_NullRaceTrackGeographicMap {} {
        return
    }

    constructor {} {
        my initDefaults_NullRaceTrackGeographicMap
        next
        my initFields_NullRaceTrackGeographicMap
    }
    

    method getId {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getName {} {
        ::error [jexception RuntimeException {}]
    }
    

    method reset {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getAllBinaryTiledLayer {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCellPositionsAt {layer currentCellPositionArray cellPositionArray} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCellPositionAtXY {x y} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCellPositionAtXYNoThrow {x y} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCellTypeFromMapCellTypeInt {cellTypeId} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCellTypeAtXY {x y} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCellTypeAt {geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGeographicMapCellPositionFactory {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGeographicMapCellPositionFactoryInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getForegroundBasicColor {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getBackgroundBasicColor {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getRaceTrackInfo {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setRaceTrackInfo {aRaceTrackInfo} {
        ::error [jexception RuntimeException {}]
    }
    

    method getRaceTrackData {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setRaceTrackData {raceTrackData} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap} ::NullRaceTrackGeographicMap {::RaceTrackGeographicMapInterface}

namespace eval ::NullRaceTrackGeographicMap {
    variable NULL_RACE_TRACK_GEOGRAPHIC_MAPValue {}
    variable NULL_RACE_TRACK_GEOGRAPHIC_MAPSet 0
    proc staticGet_NULL_RACE_TRACK_GEOGRAPHIC_MAP {} {
        variable NULL_RACE_TRACK_GEOGRAPHIC_MAPValue
        variable NULL_RACE_TRACK_GEOGRAPHIC_MAPSet
        if {!$NULL_RACE_TRACK_GEOGRAPHIC_MAPSet} {
            set NULL_RACE_TRACK_GEOGRAPHIC_MAPSet 1
            set NULL_RACE_TRACK_GEOGRAPHIC_MAPValue [::NullRaceTrackGeographicMap new]
        }
        return $NULL_RACE_TRACK_GEOGRAPHIC_MAPValue
    }
    proc staticSet_NULL_RACE_TRACK_GEOGRAPHIC_MAP {value} {
        variable NULL_RACE_TRACK_GEOGRAPHIC_MAPValue
        variable NULL_RACE_TRACK_GEOGRAPHIC_MAPSet
        set NULL_RACE_TRACK_GEOGRAPHIC_MAPSet 1
        set NULL_RACE_TRACK_GEOGRAPHIC_MAPValue $value
    }
}


