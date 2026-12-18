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

if {[info object isa class ::RaceTrackData]} {
    oo::define ::RaceTrackData superclass ::JObject
} else {
oo::class create ::RaceTrackData {
    superclass ::JObject
}
}

oo::define ::RaceTrackData {
    method initDefaults_RaceTrackData {} {
        my variable tileSetImage miniTileSetImage cellWidth cellHeight miniCellWidth miniCellHeight mapArray cellTypeIdToGeographicMapCellTypeArray NO_OVER_PASSES_ARRAY overPassGeographicMapCellPositionArray id
        set tileSetImage {}
        set miniTileSetImage {}
        set cellWidth 0
        set cellHeight 0
        set miniCellWidth 0
        set miniCellHeight 0
        set mapArray {}
        set cellTypeIdToGeographicMapCellTypeArray {}
        set NO_OVER_PASSES_ARRAY {}
        set overPassGeographicMapCellPositionArray {}
        set id {}
    }
    method initFields_RaceTrackData {} {
        my jset tileSetImage [::NullImage::staticGet_NULL_IMAGE]
        my jset miniTileSetImage [::NullImage::staticGet_NULL_IMAGE]
        my jset cellWidth 0
        my jset cellHeight 0
        my jset miniCellWidth 0
        my jset miniCellHeight 0
        my jset mapArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY_ARRAY]
        my jset cellTypeIdToGeographicMapCellTypeArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY]
        my jset NO_OVER_PASSES_ARRAY [jarray 0 {} {ClassOrInterfaceType}]
        my jset overPassGeographicMapCellPositionArray [my jget NO_OVER_PASSES_ARRAY]
        
        return
    }
    
    constructor {id cellWidth cellHeight miniCellWidth miniCellHeight cellTypeIdToGeographicMapCellTypeArray mapArray} {
        my initDefaults_RaceTrackData
        next
        my initFields_RaceTrackData
        my jset id $id
        my jset cellWidth $cellWidth
        my jset cellHeight $cellHeight
        my jset miniCellWidth $miniCellWidth
        my jset miniCellHeight $miniCellHeight
        my jset mapArray $mapArray
        my jset cellTypeIdToGeographicMapCellTypeArray $cellTypeIdToGeographicMapCellTypeArray
    }
    

    method setMapArray {mapArray} {
        my jset mapArray $mapArray
    }
    

    method getMapArray {} {
        return [my jget mapArray]
    }
    

    method setCellTypeIdToGeographicMapCellTypeArray {cellTypeIdToGeographicMapCellTypeArray} {
        my jset cellTypeIdToGeographicMapCellTypeArray $cellTypeIdToGeographicMapCellTypeArray
    }
    

    method getCellTypeIdToGeographicMapCellTypeArray {} {
        return [my jget cellTypeIdToGeographicMapCellTypeArray]
    }
    

    method setCellWidth {cellWidth} {
        my jset cellWidth $cellWidth
    }
    

    method getCellWidth {} {
        return [my jget cellWidth]
    }
    

    method setCellHeight {cellHeight} {
        my jset cellHeight $cellHeight
    }
    

    method getCellHeight {} {
        return [my jget cellHeight]
    }
    

    method getOverPassGeographicMapCellPositionArray {} {
        return [my jget overPassGeographicMapCellPositionArray]
    }
    

    method setOverPassGeographicMapCellPositionArray {overPassGeographicMapCellPositionArray} {
        my jset overPassGeographicMapCellPositionArray $overPassGeographicMapCellPositionArray
    }
    

    method getTileSetImage {} {
        return [my jget tileSetImage]
    }
    

    method setTileSetImage {tileSetImage} {
        my jset tileSetImage $tileSetImage
    }
    

    method getMiniTileSetImage {} {
        return [my jget miniTileSetImage]
    }
    

    method setMiniTileSetImage {miniTileSetImage} {
        my jset miniTileSetImage $miniTileSetImage
    }
    

    method getMiniCellWidth {} {
        return [my jget miniCellWidth]
    }
    

    method setMiniCellWidth {miniCellWidth} {
        my jset miniCellWidth $miniCellWidth
    }
    

    method getMiniCellHeight {} {
        return [my jget miniCellHeight]
    }
    

    method setMiniCellHeight {miniCellHeight} {
        my jset miniCellHeight $miniCellHeight
    }
    

    method setId {id} {
        my jset id $id
    }
    

    method getId {} {
        return [my jget id]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData} ::RaceTrackData

namespace eval ::RaceTrackData {
}


