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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerProcessor}

if {[info object isa class ::GameInputLayerProcessor]} {
    oo::define ::GameInputLayerProcessor superclass ::LayerProcessor
} else {
oo::class create ::GameInputLayerProcessor {
    superclass ::LayerProcessor
}
}

oo::define ::GameInputLayerProcessor {
    method initDefaults_GameInputLayerProcessor {} {
    }
    method initFields_GameInputLayerProcessor {} {
        return
    }
    
    constructor {} {
        my initDefaults_GameInputLayerProcessor
        next [::GameInputLayerManager new]
        my initFields_GameInputLayerProcessor
    }
    

    method processAt {allBinaryLayerManager layerInterface index} {
        set gameInputInterface $layerInterface
        $gameInputInterface processInput $allBinaryLayerManager
    }
    

    method isProcessorLayer {layerInterface} {
        if {[$layerInterface implmentsGameInputInterface]} {
            return true
        } else {
            return false
        }
    }
}
jregisterclass {org.allbinary.game.input.GameInputLayerProcessor} ::GameInputLayerProcessor

namespace eval ::GameInputLayerProcessor {
}


