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
# package org.allbinary.game.layer.pickup

if {[info object isa class ::RaceTrackPickupLayerFactory]} {
    oo::define ::RaceTrackPickupLayerFactory superclass ::JObject
} else {
oo::class create ::RaceTrackPickupLayerFactory {
    superclass ::JObject
}
}

oo::define ::RaceTrackPickupLayerFactory {
    method initDefaults_RaceTrackPickupLayerFactory {} {
    }
    method initFields_RaceTrackPickupLayerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_RaceTrackPickupLayerFactory
        next
        my initFields_RaceTrackPickupLayerFactory
    }
    

    method getInstance {} {
        return [::RaceTrackPickupLayer new]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.RaceTrackPickupLayerFactory} ::RaceTrackPickupLayerFactory {::AllBinaryLayerFactoryInterface}

namespace eval ::RaceTrackPickupLayerFactory {
}


