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

if {[info object isa class ::BasicGeographicMapFactory]} {
    oo::define ::BasicGeographicMapFactory superclass ::JObject
} else {
oo::class create ::BasicGeographicMapFactory {
    superclass ::JObject
}
}

oo::define ::BasicGeographicMapFactory {
    method initDefaults_BasicGeographicMapFactory {} {
    }
    method initFields_BasicGeographicMapFactory {} {
        return
    }

    constructor {} {
        my initDefaults_BasicGeographicMapFactory
        next
        my initFields_BasicGeographicMapFactory
    }
    

    method getInstance {raceTrackInfo raceTrackData tiledLayerFactoryInterface geographicMapCellPositionFactoryInterface geographicMapCellTypeFactory} {
        return [::BasicGeographicMap new [[::SmallIntegerSingletonFactory::getInstance] getAt [jint [expr {[jint [expr {[junbox [$raceTrackInfo getId] intValue] + 100}]] + 1}]]] [$raceTrackInfo getName] [$raceTrackData getCellTypeIdToGeographicMapCellTypeArray] [$tiledLayerFactoryInterface getMiniInstance $raceTrackData] [[::BasicColorFactory::getInstance] jget CLEAR_COLOR] [[::BasicColorFactory::getInstance] jget CLEAR_COLOR] $geographicMapCellPositionFactoryInterface [::GeographicMapCellPositionBaseFactory new] $geographicMapCellTypeFactory]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory} ::BasicGeographicMapFactory

namespace eval ::BasicGeographicMapFactory {
}


