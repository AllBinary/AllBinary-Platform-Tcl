# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

if {[info object isa class ::AdvancedRTSGameLayerPositionFinder]} {
    oo::define ::AdvancedRTSGameLayerPositionFinder superclass ::JObject
} else {
oo::class create ::AdvancedRTSGameLayerPositionFinder {
    superclass ::JObject
}
}

oo::define ::AdvancedRTSGameLayerPositionFinder {
    method initDefaults_AdvancedRTSGameLayerPositionFinder {} {
    }
    method initFields_AdvancedRTSGameLayerPositionFinder {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_AdvancedRTSGameLayerPositionFinder
        next
        my initFields_AdvancedRTSGameLayerPositionFinder
    }
    

    method getLayerInterface {geographicMapCellPosition} {
        set layerInterface [[::DropCellPositionHistory::getInstance] getLayerInterface $geographicMapCellPosition]
        if {[expr {$layerInterface eq [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]}]} {
            set layerInterface [[::WaypointCellPositionHistory::getInstance] getLayerInterface $geographicMapCellPosition]
        }
        return $layerInterface
    }
}
jregisterclass {org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder} ::AdvancedRTSGameLayerPositionFinder {::LayerPositionFinderInterface}

namespace eval ::AdvancedRTSGameLayerPositionFinder {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AdvancedRTSGameLayerPositionFinder new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AdvancedRTSGameLayerPositionFinder::staticGet_instance]
    }
}


