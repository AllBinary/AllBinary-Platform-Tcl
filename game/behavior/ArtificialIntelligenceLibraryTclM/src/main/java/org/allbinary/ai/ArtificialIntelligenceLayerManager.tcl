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

if {[info object isa class ::ArtificialIntelligenceLayerManager]} {
    oo::define ::ArtificialIntelligenceLayerManager superclass ::LayerManager
} else {
oo::class create ::ArtificialIntelligenceLayerManager {
    superclass ::LayerManager
}
}

oo::define ::ArtificialIntelligenceLayerManager {
    method initDefaults_ArtificialIntelligenceLayerManager {} {
    }
    method initFields_ArtificialIntelligenceLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_ArtificialIntelligenceLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_ArtificialIntelligenceLayerManager
    }
}
jregisterclass {org.allbinary.ai.ArtificialIntelligenceLayerManager} ::ArtificialIntelligenceLayerManager

namespace eval ::ArtificialIntelligenceLayerManager {
}


