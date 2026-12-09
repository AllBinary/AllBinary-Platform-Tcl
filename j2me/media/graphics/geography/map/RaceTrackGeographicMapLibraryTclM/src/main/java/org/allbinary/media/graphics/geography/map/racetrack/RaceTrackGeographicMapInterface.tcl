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

if {[info object isa class ::RaceTrackGeographicMapInterface]} {
    oo::define ::RaceTrackGeographicMapInterface superclass ::JObject
} else {
oo::class create ::RaceTrackGeographicMapInterface {
    superclass ::JObject
}
}

oo::define ::RaceTrackGeographicMapInterface {
    method initDefaults_RaceTrackGeographicMapInterface {} {
    }
    method initFields_RaceTrackGeographicMapInterface {} {
        return
    }
    

    method getRaceTrackInfo {} {
        ::error [jexception AbstractMethodError getRaceTrackInfo]
    }
    

    method setRaceTrackInfo {aRaceTrackInfo} {
        ::error [jexception AbstractMethodError setRaceTrackInfo]
    }
    

    method getRaceTrackData {} {
        ::error [jexception AbstractMethodError getRaceTrackData]
    }
    

    method setRaceTrackData {raceTrackData} {
        ::error [jexception AbstractMethodError setRaceTrackData]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface} ::RaceTrackGeographicMapInterface {::GeographicMapInterface}

namespace eval ::RaceTrackGeographicMapInterface {
}


