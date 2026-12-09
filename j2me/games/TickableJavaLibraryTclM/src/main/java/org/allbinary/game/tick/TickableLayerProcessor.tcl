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
# package org.allbinary.game.tick
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerProcessor}

if {[info object isa class ::TickableLayerProcessor]} {
    oo::define ::TickableLayerProcessor superclass ::LayerProcessor
} else {
oo::class create ::TickableLayerProcessor {
    superclass ::LayerProcessor
}
}

oo::define ::TickableLayerProcessor {
    method initDefaults_TickableLayerProcessor {} {
    }
    method initFields_TickableLayerProcessor {} {
        return
    }
    
    constructor {} {
        my initDefaults_TickableLayerProcessor
        next [::TickableLayerManager new]
        my initFields_TickableLayerProcessor
    }
    

    method processAt {allBinaryLayerManager layerInterface index} {
        set tickableInterface $layerInterface
        $tickableInterface processTick $allBinaryLayerManager
    }
    

    method isProcessorLayer {layerInterface} {
        if {[$layerInterface implmentsTickableInterface]} {
            return true
        } else {
            return false
        }
    }
}
jregisterclass {org.allbinary.game.tick.TickableLayerProcessor} ::TickableLayerProcessor

namespace eval ::TickableLayerProcessor {
}


