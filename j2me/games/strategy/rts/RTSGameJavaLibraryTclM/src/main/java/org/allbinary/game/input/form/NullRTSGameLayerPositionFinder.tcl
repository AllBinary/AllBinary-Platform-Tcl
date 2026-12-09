# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

if {[info object isa class ::NullRTSGameLayerPositionFinder]} {
    oo::define ::NullRTSGameLayerPositionFinder superclass ::JObject
} else {
oo::class create ::NullRTSGameLayerPositionFinder {
    superclass ::JObject
}
}

oo::define ::NullRTSGameLayerPositionFinder {
    method initDefaults_NullRTSGameLayerPositionFinder {} {
    }
    method initFields_NullRTSGameLayerPositionFinder {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_NullRTSGameLayerPositionFinder
        next
        my initFields_NullRTSGameLayerPositionFinder
    }
    

    method getLayerInterface {geographicMapCellPosition} {
        set layerInterface [[::DropCellPositionHistory::getInstance] getLayerInterface $geographicMapCellPosition]
        return $layerInterface
    }
}
jregisterclass {org.allbinary.game.input.form.NullRTSGameLayerPositionFinder} ::NullRTSGameLayerPositionFinder {::LayerPositionFinderInterface}

namespace eval ::NullRTSGameLayerPositionFinder {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NullRTSGameLayerPositionFinder new]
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
        return [::NullRTSGameLayerPositionFinder::staticGet_instance]
    }
}


