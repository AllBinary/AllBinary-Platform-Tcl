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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::SimpleGeographicMap]} {
    oo::define ::SimpleGeographicMap superclass ::JObject
} else {
oo::class create ::SimpleGeographicMap {
    superclass ::JObject
}
}

oo::define ::SimpleGeographicMap {
    method initDefaults_SimpleGeographicMap {} {
        my variable commonStrings id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor geographicMapCellTypeFactory
        set commonStrings {}
        set id {}
        set name {}
        set cellTypeIdToGeographicMapCellType {}
        set tiledLayer {}
        set foregroundBasicColor {}
        set backgroundBasicColor {}
        set geographicMapCellTypeFactory {}
    }
    method initFields_SimpleGeographicMap {} {
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        my jset foregroundBasicColor [[::BasicColorFactory::getInstance] jget NULL_COLOR]
        my jset backgroundBasicColor [[::BasicColorFactory::getInstance] jget NULL_COLOR]
        my jset geographicMapCellTypeFactory [::GeographicMapCellTypeFactory::getInstance]
        return
    }
    
    constructor {id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor} {
        my initDefaults_SimpleGeographicMap
        next
        my initFields_SimpleGeographicMap
        my jset id $id
        my jset name $name
        my jset cellTypeIdToGeographicMapCellType $cellTypeIdToGeographicMapCellType
        my jset tiledLayer $tiledLayer
        my setBackgroundBasicColor $backgroundBasicColor
        my setForegroundBasicColor $foregroundBasicColor
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method reset {} {
    }
    

    method getAllBinaryTiledLayer {} {
        return [my jget tiledLayer]
    }
    

    method getCellTypeAt {cellPosition} {
        my variable tiledLayer
        set i_column [$cellPosition getColumn]
        set i_row [$cellPosition getRow]
        set cellTypeId [$tiledLayer getCell $i_column $i_row]
        if {[expr {$cellTypeId < 0}]} {
            set cellTypeId [$tiledLayer getAnimatedTile $cellTypeId]
        }
        return [[my jget geographicMapCellTypeFactory] get [[my jget cellTypeIdToGeographicMapCellType] get $cellTypeId]]
    }
    

    method getCellTypeFromMapCellTypeInt {cellTypeId} {
        return [[my jget cellTypeIdToGeographicMapCellType] get $cellTypeId]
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
}
jregisterclass {org.allbinary.media.graphics.geography.map.SimpleGeographicMap} ::SimpleGeographicMap

namespace eval ::SimpleGeographicMap {
}


