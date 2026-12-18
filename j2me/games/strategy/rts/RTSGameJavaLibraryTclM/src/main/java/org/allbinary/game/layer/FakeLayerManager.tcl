# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryGameLayerManager}

if {[info object isa class ::FakeLayerManager]} {
    oo::define ::FakeLayerManager superclass ::AllBinaryGameLayerManager
} else {
oo::class create ::FakeLayerManager {
    superclass ::AllBinaryGameLayerManager
}
}

oo::define ::FakeLayerManager {
    method initDefaults_FakeLayerManager {} {
        my variable geographicMapInterfaceArray cachedGeographicMapCellTypes
        set geographicMapInterfaceArray {}
        set cachedGeographicMapCellTypes {}
    }
    method initFields_FakeLayerManager {} {
        my jset geographicMapInterfaceArray [::BasicGeographicMap::staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY]
        my jset cachedGeographicMapCellTypes [::GeographicMapCellType::staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY]
        return
    }
    
    constructor {gameInfo} {
        my initDefaults_FakeLayerManager
        next [[::BasicColorFactory::getInstance] jget BLACK] [[::BasicColorFactory::getInstance] jget WHITE] $gameInfo
        my initFields_FakeLayerManager
    }
    

    method getGeographicMapInterface {} {
        return [my jget geographicMapInterfaceArray]
    }
    

    method setGeographicMapInterface {geographicMapInterfaceArray} {
        my jset geographicMapInterfaceArray $geographicMapInterfaceArray
        my jset cachedGeographicMapCellTypes [jarray [[my jget geographicMapInterfaceArray] length] {} {ClassOrInterfaceType}]
    }
    

    method geographicMapCellTypeArray {} {
        return [my jget cachedGeographicMapCellTypes]
    }
}
jregisterclass {org.allbinary.game.layer.FakeLayerManager} ::FakeLayerManager {::GeographicMapCompositeInterface}

namespace eval ::FakeLayerManager {
}


