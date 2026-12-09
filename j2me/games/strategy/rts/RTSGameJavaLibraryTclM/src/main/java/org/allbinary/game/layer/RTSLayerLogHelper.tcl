# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::RTSLayerLogHelper]} {
    oo::define ::RTSLayerLogHelper superclass ::JObject
} else {
oo::class create ::RTSLayerLogHelper {
    superclass ::JObject
}
}

oo::define ::RTSLayerLogHelper {
    method initDefaults_RTSLayerLogHelper {} {
    }
    method initFields_RTSLayerLogHelper {} {
        return
    }

    constructor {} {
        my initDefaults_RTSLayerLogHelper
        next
        my initFields_RTSLayerLogHelper
    }
    
    

    method setClosestGeographicMapCellHistory {associatedAdvancedRTSGameLayer pathsList} {
    }
    

    method trackTo {associatedAdvancedRTSGameLayer nextUnvisitedPathGeographicMapCellPosition dx dy reason} {
    }
    

    method turnTo {associatedAdvancedRTSGameLayer dx dy angleInfo angle movementAngle evading targetAngle} {
    }
    

    method doneMoving {associatedAdvancedRTSGameLayer} {
    }
    

    method closeEnough {associatedAdvancedRTSGameLayer} {
    }
    

    method movingLeft {associatedAdvancedRTSGameLayer} {
    }
    

    method movingRight {associatedAdvancedRTSGameLayer} {
    }
    

    method movingUp {associatedAdvancedRTSGameLayer} {
    }
    

    method movingDown {associatedAdvancedRTSGameLayer} {
    }
    

    method currentMoveEnded {associatedAdvancedRTSGameLayer} {
    }
    

    method evade {associatedAdvancedRTSGameLayer} {
    }
    

    method rotateLeft {associatedAdvancedRTSGameLayer} {
    }
    

    method rotateRight {associatedAdvancedRTSGameLayer} {
    }
    

    method handle {associatedAdvancedRTSGameLayer movementAngle} {
    }
    

    method noRotation {associatedAdvancedRTSGameLayer} {
    }
    

    method notOnPath {associatedAdvancedRTSGameLayer geographicMapCellHistory currentGeographicMapCellPosition pathList} {
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayerLogHelper} ::RTSLayerLogHelper

namespace eval ::RTSLayerLogHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::RTSLayerLogHelper new]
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
        return [::RTSLayerLogHelper::staticGet_instance]
    }
}


