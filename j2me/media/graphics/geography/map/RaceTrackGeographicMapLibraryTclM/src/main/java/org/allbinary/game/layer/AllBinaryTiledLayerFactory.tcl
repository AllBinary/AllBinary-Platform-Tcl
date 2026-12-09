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
# package org.allbinary.game.layer

if {[info object isa class ::AllBinaryTiledLayerFactory]} {
    oo::define ::AllBinaryTiledLayerFactory superclass ::JObject
} else {
oo::class create ::AllBinaryTiledLayerFactory {
    superclass ::JObject
}
}

oo::define ::AllBinaryTiledLayerFactory {
    method initDefaults_AllBinaryTiledLayerFactory {} {
    }
    method initFields_AllBinaryTiledLayerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_AllBinaryTiledLayerFactory
        next
        my initFields_AllBinaryTiledLayerFactory
    }
    

    method getInstance {raceTrackInfo raceTrackData} {
        set allbinaryTiledLayer {}
        set tiledLayer [[::TiledLayerFactory new] getInstance $raceTrackData]
        set allbinaryTiledLayer [::AllBinaryJ2METiledLayer new [$raceTrackData getId] $tiledLayer [$raceTrackData getMapArray] [junbox [[::BasicColorFactory::getInstance] jget RED] intValue]]
        $allbinaryTiledLayer setCells [$raceTrackData getMapArray]
        return $allbinaryTiledLayer
    }
    

    method getMiniInstance {raceTrackData} {
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        set tiledLayer [[::TiledLayerFactory new] getMiniInstance $raceTrackData]
        set allbinaryTiledLayer [::AllBinaryJ2METiledLayer new [$smallIntegerSingletonFactory getAt [jint [expr {[jint [expr {[junbox [$raceTrackData getId] intValue] + 100}]] + 1}]]] $tiledLayer [$raceTrackData getMapArray] [junbox [[::BasicColorFactory::getInstance] jget RED] intValue]]
        $allbinaryTiledLayer setCells [$raceTrackData getMapArray]
        return $allbinaryTiledLayer
    }
}
jregisterclass {org.allbinary.game.layer.AllBinaryTiledLayerFactory} ::AllBinaryTiledLayerFactory {::AllBinaryTiledLayerFactoryInterface}

namespace eval ::AllBinaryTiledLayerFactory {
}


