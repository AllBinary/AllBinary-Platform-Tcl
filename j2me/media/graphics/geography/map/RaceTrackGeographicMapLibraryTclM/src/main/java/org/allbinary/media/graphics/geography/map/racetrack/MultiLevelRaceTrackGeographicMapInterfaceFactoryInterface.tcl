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

if {[info object isa class ::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface]} {
    oo::define ::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface {
    method initDefaults_MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface {} {
    }
    method initFields_MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface {} {
        return
    }
    

    method getFirstWaveWithTrack {track} {
        ::error [jexception AbstractMethodError getFirstWaveWithTrack]
    }
    

    method getTotalTracks {} {
        ::error [jexception AbstractMethodError getTotalTracks]
    }
    

    method getTotalLevels {} {
        ::error [jexception AbstractMethodError getTotalLevels]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface} ::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface {::RaceTrackGeographicMapInterfaceFactoryInterface}

namespace eval ::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface {
}


