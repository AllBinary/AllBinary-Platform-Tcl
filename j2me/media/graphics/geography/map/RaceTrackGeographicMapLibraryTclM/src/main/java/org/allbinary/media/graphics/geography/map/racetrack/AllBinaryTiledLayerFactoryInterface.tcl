# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

if {[info object isa class ::AllBinaryTiledLayerFactoryInterface]} {
    oo::define ::AllBinaryTiledLayerFactoryInterface superclass ::JObject
} else {
oo::class create ::AllBinaryTiledLayerFactoryInterface {
    superclass ::JObject
}
}

oo::define ::AllBinaryTiledLayerFactoryInterface {
    method initDefaults_AllBinaryTiledLayerFactoryInterface {} {
    }
    method initFields_AllBinaryTiledLayerFactoryInterface {} {
        return
    }
    

    method getInstance {raceTrackInfo raceTrackData} {
        ::error [jexception AbstractMethodError getInstance]
    }
    

    method getMiniInstance {raceTrackData} {
        ::error [jexception AbstractMethodError getMiniInstance]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface} ::AllBinaryTiledLayerFactoryInterface

namespace eval ::AllBinaryTiledLayerFactoryInterface {
}


