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
# package org.allbinary.game.input

if {[info object isa class ::RTSGameLayerPositionFinder]} {
    oo::define ::RTSGameLayerPositionFinder superclass ::JObject
} else {
oo::class create ::RTSGameLayerPositionFinder {
    superclass ::JObject
}
}

oo::define ::RTSGameLayerPositionFinder {
    method initDefaults_RTSGameLayerPositionFinder {} {
    }
    method initFields_RTSGameLayerPositionFinder {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_RTSGameLayerPositionFinder
        next
        my initFields_RTSGameLayerPositionFinder
    }
    

    method getLayerInterface {geographicMapCellPosition} {
        return [[::DropCellPositionHistory::getInstance] getLayerInterface $geographicMapCellPosition]
    }
}
jregisterclass {org.allbinary.game.input.RTSGameLayerPositionFinder} ::RTSGameLayerPositionFinder {::LayerPositionFinderInterface}

namespace eval ::RTSGameLayerPositionFinder {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::RTSGameLayerPositionFinder new]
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
        return [::RTSGameLayerPositionFinder::staticGet_instance]
    }
}


