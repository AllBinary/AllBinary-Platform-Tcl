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
# package org.allbinary.layer

if {[info object isa class ::LayerProcessor]} {
    oo::define ::LayerProcessor superclass ::JObject
} else {
oo::class create ::LayerProcessor {
    superclass ::JObject
}
}

oo::define ::LayerProcessor {
    method initDefaults_LayerProcessor {} {
        my variable commonStrings layerManager
        set commonStrings {}
        set layerManager {}
    }
    method initFields_LayerProcessor {} {
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {layerManager} {
        my initDefaults_LayerProcessor
        next
        my initFields_LayerProcessor
        my jset layerManager $layerManager
    }
    

    method processAt {allBinaryLayerManager layerInterface index} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method isProcessorLayer {layerInterface} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method getLayerManager {} {
        return [my jget layerManager]
    }
    

    method process {allBinaryLayerManager} {
        set layerManager [my getLayerManager]
        set size [$layerManager getSize]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            my processAt $allBinaryLayerManager [$layerManager getLayerAt $index] $index
        }
    }
}
jregisterclass {org.allbinary.layer.LayerProcessor} ::LayerProcessor {::LayerProcessorInterface}

namespace eval ::LayerProcessor {
}


