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

if {[info object isa class ::RaceTrackGeographicMapInterfaceFactoryInterface]} {
    oo::define ::RaceTrackGeographicMapInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::RaceTrackGeographicMapInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::RaceTrackGeographicMapInterfaceFactoryInterface {
    method initDefaults_RaceTrackGeographicMapInterfaceFactoryInterface {} {
    }
    method initFields_RaceTrackGeographicMapInterfaceFactoryInterface {} {
        return
    }
    

    method getLevelInstance {id} {
        ::error [jexception AbstractMethodError getLevelInstance]
    }
    

    method getTrackInstance {id} {
        ::error [jexception AbstractMethodError getTrackInstance]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterfaceFactoryInterface} ::RaceTrackGeographicMapInterfaceFactoryInterface

namespace eval ::RaceTrackGeographicMapInterfaceFactoryInterface {
}


