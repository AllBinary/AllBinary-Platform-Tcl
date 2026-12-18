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

if {[info object isa class ::RaceTrackInfo]} {
    oo::define ::RaceTrackInfo superclass ::JObject
} else {
oo::class create ::RaceTrackInfo {
    superclass ::JObject
}
}

oo::define ::RaceTrackInfo {
    method initDefaults_RaceTrackInfo {} {
        my variable id name raceTrackFrictionProperties foregroundBasicColor backgroundBasicColor qualifyTime worstContinuePosition totalLaps
        set id {}
        set name {}
        set raceTrackFrictionProperties {}
        set foregroundBasicColor {}
        set backgroundBasicColor {}
        set qualifyTime 0
        set worstContinuePosition 0
        set totalLaps 0
    }
    method initFields_RaceTrackInfo {} {
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {id name raceTrackFrictionProperties foregroundBasicColor backgroundBasicColor qualifyTime worstContinuePosition totalLaps} {
        my initDefaults_RaceTrackInfo
        next
        my jset id $id
        my jset name $name
        my jset raceTrackFrictionProperties $raceTrackFrictionProperties
        my jset backgroundBasicColor $backgroundBasicColor
        my jset foregroundBasicColor $foregroundBasicColor
        my jset qualifyTime $qualifyTime
        my jset worstContinuePosition $worstContinuePosition
        my jset totalLaps $totalLaps
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method setId {id} {
        my jset id $id
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method getQualifyTime {} {
        return [my jget qualifyTime]
    }
    

    method setQualifyTime {qualifyTime} {
        my jset qualifyTime $qualifyTime
    }
    

    method getWorstContinuePosition {} {
        return [my jget worstContinuePosition]
    }
    

    method setWorstContinuePosition {worstContinuePosition} {
        my jset worstContinuePosition $worstContinuePosition
    }
    

    method getTotalLaps {} {
        return [my jget totalLaps]
    }
    

    method setTotalLaps {totalLaps} {
        my jset totalLaps $totalLaps
    }
    

    method getForegroundBasicColor {} {
        return [my jget foregroundBasicColor]
    }
    

    method setForegroundBasicColor {foregroundBasicColor} {
        my jset foregroundBasicColor $foregroundBasicColor
    }
    

    method getBackgroundBasicColor {} {
        return [my jget backgroundBasicColor]
    }
    

    method setBackgroundBasicColor {backgroundBasicColor} {
        my jset backgroundBasicColor $backgroundBasicColor
    }
    

    method getRaceTrackFrictionProperties {} {
        return [my jget raceTrackFrictionProperties]
    }
    

    method setRaceTrackFrictionProperties {raceTrackFrictionProperties} {
        my jset raceTrackFrictionProperties $raceTrackFrictionProperties
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo} ::RaceTrackInfo

namespace eval ::RaceTrackInfo {
}


