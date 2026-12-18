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
# package org.allbinary.media.graphics.geography.map.racetrack.threed

if {[info object isa class ::AllBinaryThreedTiledLayerFactory]} {
    oo::define ::AllBinaryThreedTiledLayerFactory superclass ::JObject
} else {
oo::class create ::AllBinaryThreedTiledLayerFactory {
    superclass ::JObject
}
}

oo::define ::AllBinaryThreedTiledLayerFactory {
    method initDefaults_AllBinaryThreedTiledLayerFactory {} {
    }
    method initFields_AllBinaryThreedTiledLayerFactory {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method getInstance {raceTrackInfo raceTrackData} {
        ::error [jexception Exception "No Threed"]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.threed.AllBinaryThreedTiledLayerFactory} ::AllBinaryThreedTiledLayerFactory

namespace eval ::AllBinaryThreedTiledLayerFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AllBinaryThreedTiledLayerFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AllBinaryThreedTiledLayerFactory::staticGet_instance]
    }
}


