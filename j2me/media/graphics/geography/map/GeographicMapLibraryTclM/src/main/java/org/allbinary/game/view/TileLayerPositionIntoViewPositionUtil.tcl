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
# package org.allbinary.game.view

if {[info object isa class ::TileLayerPositionIntoViewPositionUtil]} {
    oo::define ::TileLayerPositionIntoViewPositionUtil superclass ::JObject
} else {
oo::class create ::TileLayerPositionIntoViewPositionUtil {
    superclass ::JObject
}
}

oo::define ::TileLayerPositionIntoViewPositionUtil {
    method initDefaults_TileLayerPositionIntoViewPositionUtil {} {
    }
    method initFields_TileLayerPositionIntoViewPositionUtil {} {
        return
    }

    constructor {} {
        my initDefaults_TileLayerPositionIntoViewPositionUtil
        next
        my initFields_TileLayerPositionIntoViewPositionUtil
    }
    
}
jregisterclass {org.allbinary.game.view.TileLayerPositionIntoViewPositionUtil} ::TileLayerPositionIntoViewPositionUtil

namespace eval ::TileLayerPositionIntoViewPositionUtil {
    proc init {gameCanvasInterface viewPosition} {
        set geographicMapCompositeInterface [$gameCanvasInterface getLayerManager]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        $viewPosition setTiledLayer $tiledLayer
    }
}


