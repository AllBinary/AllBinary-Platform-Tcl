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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseRaceTrackGeographicMap}

if {[info object isa class ::RaceTrackGeographicMap]} {
    oo::define ::RaceTrackGeographicMap superclass ::BaseRaceTrackGeographicMap
} else {
oo::class create ::RaceTrackGeographicMap {
    superclass ::BaseRaceTrackGeographicMap
}
}

oo::define ::RaceTrackGeographicMap {
    method initDefaults_RaceTrackGeographicMap {} {
        my jset customMapGenerator {}
    }
    method initFields_RaceTrackGeographicMap {} {
        
        return
    }
    
    constructor {raceTrackInfo raceTrackData tiledLayerFactoryInterface geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory customMapGeneratorBaseFactory} {
        my initDefaults_RaceTrackGeographicMap
        next $raceTrackInfo $raceTrackData [$tiledLayerFactoryInterface getInstance $raceTrackInfo $raceTrackData] [[::BasicGeographicMapFactory new] getInstance $raceTrackInfo $raceTrackData $tiledLayerFactoryInterface $geographicMapCellPositionFactoryInterface $geographicMapCellTypeFactory] $geographicMapCellPositionFactoryInterface $geographicMapCellPositionBaseFactory $geographicMapCellTypeFactory
        my initFields_RaceTrackGeographicMap
        my jset customMapGenerator [$customMapGeneratorBaseFactory create [self]]
    }
    

    method getCustomMapGenerator {} {
        return [my jget customMapGenerator]
    }
    

    method isValid {geographicMapCellPosition} {
        set customMapArray [[my jget customMapGenerator] getCustomMapArray]
        if {[expr {[$geographicMapCellPosition getColumn] >= [[$customMapArray get 0] length]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Column: "
            $stringBuffer appendint [$geographicMapCellPosition getColumn]
            $stringBuffer append " not in: "
            $stringBuffer appendint [[$customMapArray get 0] length]
            [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
            if {[expr {[$geographicMapCellPosition getColumn] == [[$customMapArray get 0] length]}]} {
                return true
            } else {
                return false
            }
        } elseif {[expr {[$geographicMapCellPosition getRow] > [$customMapArray length]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Row: "
            $stringBuffer appendint [$geographicMapCellPosition getRow]
            $stringBuffer append " not in: "
            $stringBuffer appendint [$customMapArray length]
            [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
            if {[expr {[$geographicMapCellPosition getRow] == [$customMapArray length]}]} {
                return true
            } else {
                return false
            }
        }
        return true
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap} ::RaceTrackGeographicMap

namespace eval ::RaceTrackGeographicMap {
}


