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

if {[info object isa class ::WaypointPathRunnableBase]} {
    oo::define ::WaypointPathRunnableBase superclass ::JObject
} else {
oo::class create ::WaypointPathRunnableBase {
    superclass ::JObject
}
}

oo::define ::WaypointPathRunnableBase {
    method initDefaults_WaypointPathRunnableBase {} {
        my variable layerDistanceUtil pathFindingLayer targetPathFindingLayer priorityP runningP
        set layerDistanceUtil {}
        set pathFindingLayer {}
        set targetPathFindingLayer {}
        set priorityP 0
        set runningP false
    }
    method initFields_WaypointPathRunnableBase {} {
        my jset layerDistanceUtil [::LayerDistanceUtil::getInstance]
        my jset pathFindingLayer [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        my jset targetPathFindingLayer [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        my jset priorityP [::Integer::staticGet_MAX_VALUE]
        
        return
    }

    constructor {} {
        my initDefaults_WaypointPathRunnableBase
        next
        my initFields_WaypointPathRunnableBase
    }
    

    method isRunning {} {
        return [my jget runningP]
    }
    

    method setRunning {isRunning} {
        my jset runningP $isRunning
    }
    

    method setThread {thread} {
    }
    

    method setTargetLayer {waypointLayer} {
        my jset targetPathFindingLayer $waypointLayer
        my setPriority
    }
    

    method setPriority {} {
        set pathFindingLayer [my jget pathFindingLayer]
        set targetLayer [my jget targetPathFindingLayer]
        if {[expr {$targetLayer ne {}}]} {
            set distance [[my jget layerDistanceUtil] getDistance $targetLayer $pathFindingLayer]
            set distanceCategory [jdiv $distance 70]
            my jset priorityP $distanceCategory
        }
    }
    

    method getTargetLayer {} {
        return [my jget targetPathFindingLayer]
    }
    

    method setUnitLayer {unitLayer} {
        my jset pathFindingLayer $unitLayer
    }
    

    method getPriority {} {
        return [my jget priorityP]
    }
    

    method isDone {} {
        return true
    }
    

    method run {} {
    }
    

    method reset {} {
    }
}
jregisterclass {org.allbinary.game.layer.WaypointPathRunnableBase} ::WaypointPathRunnableBase {::RunnableInterface ::PriorityRunnable}

namespace eval ::WaypointPathRunnableBase {
}


