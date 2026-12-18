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

if {[info object isa class ::RaceTrackFrictionProperties]} {
    oo::define ::RaceTrackFrictionProperties superclass ::JObject
} else {
oo::class create ::RaceTrackFrictionProperties {
    superclass ::JObject
}
}

oo::define ::RaceTrackFrictionProperties {
    method initDefaults_RaceTrackFrictionProperties {} {
        my variable ROAD_FRICTION_NOMINATOR GROUND_FRICTION_NOMINATOR
        set ROAD_FRICTION_NOMINATOR 0
        set GROUND_FRICTION_NOMINATOR 0
    }
    method initFields_RaceTrackFrictionProperties {} {
        
        
        return
    }
    
    constructor {roadFriction groundFriction} {
        my initDefaults_RaceTrackFrictionProperties
        next
        my jset ROAD_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $roadFriction}]]
        my jset GROUND_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $groundFriction}]]
    }
    

    method getRoadFrictionNominator {} {
        return [my jget ROAD_FRICTION_NOMINATOR]
    }
    

    method getGroundFrictionNominator {} {
        return [my jget GROUND_FRICTION_NOMINATOR]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties} ::RaceTrackFrictionProperties

namespace eval ::RaceTrackFrictionProperties {
}


