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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

if {[info object isa class ::RaceTrackAdjacentDropLayerFactory]} {
    oo::define ::RaceTrackAdjacentDropLayerFactory superclass ::JObject
} else {
oo::class create ::RaceTrackAdjacentDropLayerFactory {
    superclass ::JObject
}
}

oo::define ::RaceTrackAdjacentDropLayerFactory {
    method initDefaults_RaceTrackAdjacentDropLayerFactory {} {
        my variable list basicArrayListUtil
        set list {}
        set basicArrayListUtil {}
    }
    method initFields_RaceTrackAdjacentDropLayerFactory {} {
        my jset list [::BasicArrayListD new]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_RaceTrackAdjacentDropLayerFactory
        next
        my initFields_RaceTrackAdjacentDropLayerFactory
    }
    

    method clear {} {
        [my jget list] clear
    }
    
    

    method getSize {} {
        return [[my jget list] size]
    }
    

    method getRandomInstance {} {
        return [[my jget basicArrayListUtil] getRandom [my jget list]]
    }
    

    method add {layerInterfaceFactoryInterface} {
        [my jget list] add $layerInterfaceFactoryInterface
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory} ::RaceTrackAdjacentDropLayerFactory

namespace eval ::RaceTrackAdjacentDropLayerFactory {
    variable DROP_LAYER_FACTORYValue {}
    variable DROP_LAYER_FACTORYSet 0
    proc staticGet_DROP_LAYER_FACTORY {} {
        variable DROP_LAYER_FACTORYValue
        variable DROP_LAYER_FACTORYSet
        if {!$DROP_LAYER_FACTORYSet} {
            set DROP_LAYER_FACTORYSet 1
            set DROP_LAYER_FACTORYValue [::RaceTrackAdjacentDropLayerFactory new]
        }
        return $DROP_LAYER_FACTORYValue
    }
    proc staticSet_DROP_LAYER_FACTORY {value} {
        variable DROP_LAYER_FACTORYValue
        variable DROP_LAYER_FACTORYSet
        set DROP_LAYER_FACTORYSet 1
        set DROP_LAYER_FACTORYValue $value
    }
    proc getInstance {} {
        return [::RaceTrackAdjacentDropLayerFactory::staticGet_DROP_LAYER_FACTORY]
    }
}


