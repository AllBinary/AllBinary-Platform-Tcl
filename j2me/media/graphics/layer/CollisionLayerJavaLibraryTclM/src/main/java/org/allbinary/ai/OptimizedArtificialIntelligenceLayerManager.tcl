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
# package org.allbinary.ai
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManager}

if {[info object isa class ::OptimizedArtificialIntelligenceLayerManager]} {
    oo::define ::OptimizedArtificialIntelligenceLayerManager superclass ::LayerManager
} else {
oo::class create ::OptimizedArtificialIntelligenceLayerManager {
    superclass ::LayerManager
}
}

oo::define ::OptimizedArtificialIntelligenceLayerManager {
    method initDefaults_OptimizedArtificialIntelligenceLayerManager {} {
    }
    method initFields_OptimizedArtificialIntelligenceLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_OptimizedArtificialIntelligenceLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_OptimizedArtificialIntelligenceLayerManager
    }
}
jregisterclass {org.allbinary.ai.OptimizedArtificialIntelligenceLayerManager} ::OptimizedArtificialIntelligenceLayerManager

namespace eval ::OptimizedArtificialIntelligenceLayerManager {
}


