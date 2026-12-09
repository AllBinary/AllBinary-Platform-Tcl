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

if {[info object isa class ::RaceTrackRoadsGeographicMapCellHistoryFactory]} {
    oo::define ::RaceTrackRoadsGeographicMapCellHistoryFactory superclass ::JObject
} else {
oo::class create ::RaceTrackRoadsGeographicMapCellHistoryFactory {
    superclass ::JObject
}
}

oo::define ::RaceTrackRoadsGeographicMapCellHistoryFactory {
    method initDefaults_RaceTrackRoadsGeographicMapCellHistoryFactory {} {
    }
    method initFields_RaceTrackRoadsGeographicMapCellHistoryFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_RaceTrackRoadsGeographicMapCellHistoryFactory
        next
        my initFields_RaceTrackRoadsGeographicMapCellHistoryFactory
    }
    
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory} ::RaceTrackRoadsGeographicMapCellHistoryFactory

namespace eval ::RaceTrackRoadsGeographicMapCellHistoryFactory {
    variable geographicMapCellHistoryValue {}
    variable geographicMapCellHistorySet 0
    proc staticGet_geographicMapCellHistory {} {
        variable geographicMapCellHistoryValue
        variable geographicMapCellHistorySet
        if {!$geographicMapCellHistorySet} {
            set geographicMapCellHistorySet 1
            set geographicMapCellHistoryValue [::GeographicMapCellHistory new]
        }
        return $geographicMapCellHistoryValue
    }
    proc staticSet_geographicMapCellHistory {value} {
        variable geographicMapCellHistoryValue
        variable geographicMapCellHistorySet
        set geographicMapCellHistorySet 1
        set geographicMapCellHistoryValue $value
    }
    proc getInstance {} {
        return [::RaceTrackRoadsGeographicMapCellHistoryFactory::staticGet_geographicMapCellHistory]
    }
}


