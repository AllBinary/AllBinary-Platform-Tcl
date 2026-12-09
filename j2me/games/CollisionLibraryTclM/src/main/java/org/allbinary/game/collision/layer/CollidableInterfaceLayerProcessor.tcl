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
# package org.allbinary.game.collision.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerProcessor}

if {[info object isa class ::CollidableInterfaceLayerProcessor]} {
    oo::define ::CollidableInterfaceLayerProcessor superclass ::LayerProcessor
} else {
oo::class create ::CollidableInterfaceLayerProcessor {
    superclass ::LayerProcessor
}
}

oo::define ::CollidableInterfaceLayerProcessor {
    method initDefaults_CollidableInterfaceLayerProcessor {} {
    }
    method initFields_CollidableInterfaceLayerProcessor {} {
        return
    }
    
    constructor {} {
        my initDefaults_CollidableInterfaceLayerProcessor
        next [::CollidableInterfaceLayerManager new]
        my initFields_CollidableInterfaceLayerProcessor
    }
    

    method processAt {allBinaryLayerManager layerInterface index} {
        set collidableInterfaceCompositeInterface $layerInterface
        if {[[$collidableInterfaceCompositeInterface getCollidableInferface] isCollidable $collidableInterfaceCompositeInterface]} {
            [::AllBinaryCollisionManager::getInstance] process [my getLayerManager] $collidableInterfaceCompositeInterface $index
        }
    }
    

    method isProcessorLayer {layerInterface} {
        if {[$layerInterface implmentsCollidableInterface]} {
            return true
        } else {
            return false
        }
    }
}
jregisterclass {org.allbinary.game.collision.layer.CollidableInterfaceLayerProcessor} ::CollidableInterfaceLayerProcessor

namespace eval ::CollidableInterfaceLayerProcessor {
}


