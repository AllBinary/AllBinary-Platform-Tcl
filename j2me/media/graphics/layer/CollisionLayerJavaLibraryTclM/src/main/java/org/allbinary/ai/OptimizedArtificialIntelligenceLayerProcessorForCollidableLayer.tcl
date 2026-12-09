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

if {[info object isa class ::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer]} {
    oo::define ::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer superclass ::LayerProcessor
} else {
oo::class create ::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer {
    superclass ::LayerProcessor
}
}

oo::define ::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer {
    method initDefaults_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer {} {
    }
    method initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer {} {
        return
    }
    
    constructor {} {
        my initDefaults_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
        next [::OptimizedArtificialIntelligenceLayerManager new]
        my initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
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
jregisterclass {org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer} ::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer

namespace eval ::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer {
}


