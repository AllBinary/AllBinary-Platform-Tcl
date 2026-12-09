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

if {[info object isa class ::TiledLayerFactory]} {
    oo::define ::TiledLayerFactory superclass ::JObject
} else {
oo::class create ::TiledLayerFactory {
    superclass ::JObject
}
}

oo::define ::TiledLayerFactory {
    method initDefaults_TiledLayerFactory {} {
    }
    method initFields_TiledLayerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_TiledLayerFactory
        next
        my initFields_TiledLayerFactory
    }
    

    method getInstance {raceTrackData} {
        set mapArray [$raceTrackData getMapArray]
        return [::TiledLayer new [[$mapArray get 0] length] [$mapArray length] [$raceTrackData getTileSetImage] [$raceTrackData getCellWidth] [$raceTrackData getCellHeight]]
    }
    

    method getMiniInstance {raceTrackData} {
        set mapArray [$raceTrackData getMapArray]
        return [::TiledLayer new [[$mapArray get 0] length] [$mapArray length] [$raceTrackData getMiniTileSetImage] [$raceTrackData getMiniCellWidth] [$raceTrackData getMiniCellHeight]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory} ::TiledLayerFactory

namespace eval ::TiledLayerFactory {
}


