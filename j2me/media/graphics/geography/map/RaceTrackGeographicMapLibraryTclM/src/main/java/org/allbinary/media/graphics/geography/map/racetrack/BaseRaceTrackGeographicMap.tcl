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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicGeographicMap}

if {[info object isa class ::BaseRaceTrackGeographicMap]} {
    oo::define ::BaseRaceTrackGeographicMap superclass ::BasicGeographicMap
} else {
oo::class create ::BaseRaceTrackGeographicMap {
    superclass ::BasicGeographicMap
}
}

oo::define ::BaseRaceTrackGeographicMap {
    method initDefaults_BaseRaceTrackGeographicMap {} {
        my variable logUtil raceTrackInfo raceTrackData miniGeographicMap
        set logUtil {}
        set raceTrackInfo {}
        set raceTrackData {}
        set miniGeographicMap {}
    }
    method initFields_BaseRaceTrackGeographicMap {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {raceTrackInfo raceTrackData tiledLayer miniGeographicMap geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory} {
        my initDefaults_BaseRaceTrackGeographicMap
        next [$raceTrackInfo getId] [$raceTrackInfo getName] [$raceTrackData getCellTypeIdToGeographicMapCellTypeArray] $tiledLayer [$raceTrackInfo getForegroundBasicColor] [$raceTrackInfo getBackgroundBasicColor] $geographicMapCellPositionFactoryInterface $geographicMapCellPositionBaseFactory $geographicMapCellTypeFactory
        my initFields_BaseRaceTrackGeographicMap
        my jset raceTrackInfo $raceTrackInfo
        my jset raceTrackData $raceTrackData
        my jset miniGeographicMap $miniGeographicMap
        set miniTiledLayer [[my jget miniGeographicMap] getAllBinaryTiledLayer]
        if {[expr {[$miniTiledLayer getColumns] != [[my getGeographicMapCellPositionFactory] getColumns]}]} {
            set error [jstr [[[[[::StringMaker new] append "RaceTrackMap has incorrect Mini Map columns: "] appendint [$miniTiledLayer getColumns]] append " != "] appendint [[my getGeographicMapCellPositionFactory] getColumns]]]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget EXCEPTION] [self] [$commonStrings jget CONSTRUCTOR]
            ::error [jexception Exception $error]
        }
        if {[expr {[$miniTiledLayer getRows] != [[my getGeographicMapCellPositionFactory] getRows]}]} {
            set error "RaceTrackMap has incorrect Mini Map rows"
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget EXCEPTION] [self] [$commonStrings jget CONSTRUCTOR]
            ::error [jexception Exception $error]
        }
    }
    

    method getRaceTrackInfo {} {
        return [my jget raceTrackInfo]
    }
    

    method setRaceTrackInfo {aRaceTrackInfo} {
        my jset raceTrackInfo $aRaceTrackInfo
    }
    

    method setMiniBasicGeographicMap {miniBasicGeographicMap} {
        my jset miniGeographicMap $miniBasicGeographicMap
    }
    

    method getMiniBasicGeographicMap {} {
        return [my jget miniGeographicMap]
    }
    

    method getRaceTrackData {} {
        return [my jget raceTrackData]
    }
    

    method setRaceTrackData {raceTrackData} {
        my jset raceTrackData $raceTrackData
    }
    

    method getId {} {
        return [my [jsupermethod [self class] getId]]
    }
    

    method getName {} {
        return [my [jsupermethod [self class] getName]]
    }
    

    method reset {} {
        my [jsupermethod [self class] reset]
    }
    

    method getAllBinaryTiledLayer {} {
        return [my [jsupermethod [self class] getAllBinaryTiledLayer]]
    }
    

    method getCellTypeFromMapCellTypeInt {cellTypeId} {
        return [my [jsupermethod [self class] getCellTypeFromMapCellTypeInt] $cellTypeId]
    }
    

    method getCellTypeAt {cellPosition} {
        return [my [jsupermethod [self class] getCellTypeAt] $cellPosition]
    }
    

    method getForegroundBasicColor {} {
        return [my [jsupermethod [self class] getForegroundBasicColor]]
    }
    

    method getBackgroundBasicColor {} {
        return [my [jsupermethod [self class] getBackgroundBasicColor]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap} ::BaseRaceTrackGeographicMap {::RaceTrackGeographicMapInterface}

namespace eval ::BaseRaceTrackGeographicMap {
}


