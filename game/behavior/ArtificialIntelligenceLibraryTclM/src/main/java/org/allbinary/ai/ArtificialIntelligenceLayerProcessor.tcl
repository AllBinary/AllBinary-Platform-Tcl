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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerProcessor}

if {[info object isa class ::ArtificialIntelligenceLayerProcessor]} {
    oo::define ::ArtificialIntelligenceLayerProcessor superclass ::LayerProcessor
} else {
oo::class create ::ArtificialIntelligenceLayerProcessor {
    superclass ::LayerProcessor
}
}

oo::define ::ArtificialIntelligenceLayerProcessor {
    method initDefaults_ArtificialIntelligenceLayerProcessor {} {
    }
    method initFields_ArtificialIntelligenceLayerProcessor {} {
        return
    }
    
    constructor {} {
        my initDefaults_ArtificialIntelligenceLayerProcessor
        next [::ArtificialIntelligenceLayerManager new]
        my initFields_ArtificialIntelligenceLayerProcessor
    }
    

    method processAt {allBinaryLayerManager layerInterface index} {
        set artificialIntelligenceCompositeInterface $layerInterface
        [$artificialIntelligenceCompositeInterface getArtificialIntelligenceInterface] processAI $allBinaryLayerManager
    }
    

    method isProcessorLayer {layerInterface} {
        if {[$layerInterface implmentsArtificialIntelligenceCompositeInterface]} {
            return true
        } else {
            return false
        }
    }
}
jregisterclass {org.allbinary.ai.ArtificialIntelligenceLayerProcessor} ::ArtificialIntelligenceLayerProcessor

namespace eval ::ArtificialIntelligenceLayerProcessor {
}


