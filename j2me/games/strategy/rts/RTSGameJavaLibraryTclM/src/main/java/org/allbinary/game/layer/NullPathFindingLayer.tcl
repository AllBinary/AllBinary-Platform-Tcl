# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::NullPathFindingLayer]} {
    oo::define ::NullPathFindingLayer superclass ::JObject
} else {
oo::class create ::NullPathFindingLayer {
    superclass ::JObject
}
}

oo::define ::NullPathFindingLayer {
    method initDefaults_NullPathFindingLayer {} {
    }
    method initFields_NullPathFindingLayer {} {
        return
    }

    constructor {} {
        my initDefaults_NullPathFindingLayer
        next
        my initFields_NullPathFindingLayer
    }
    

    method getName {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getEndGeographicMapCellPositionList {} {
        ::error [jexception RuntimeException {}]
    }
    

    method shouldHandleStartSameAsEnd {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGeographicMapCellPositionArea {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getHudPaintable {} {
        ::error [jexception RuntimeException {}]
    }
    

    method handleCost {ownerLayer} {
        ::error [jexception RuntimeException {}]
    }
    

    method getParentLayer {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getRTSLayer2LogHelper {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setTarget {targetGameLayer} {
        ::error [jexception RuntimeException {}]
    }
    

    method init {geographicMapCellHistory geographicMapCellPositionBasicArrayList} {
        ::error [jexception RuntimeException {}]
    }
    

    method getMoveOutOfBuildAreaPath {geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method setClosestGeographicMapCellHistory {pathsList} {
        ::error [jexception RuntimeException {}]
    }
    

    method teleportTo {geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method setLoad {resource} {
        ::error [jexception RuntimeException {}]
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isSelected {} {
        ::error [jexception RuntimeException {}]
    }
    

    method shouldAddWaypointFromBuilding {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isShowMoreCaptionStates {} {
        ::error [jexception RuntimeException {}]
    }
    

    method trackTo {reason} {
        ::error [jexception RuntimeException {}]
    }
    

    method trackToDXY {dx dy} {
        ::error [jexception RuntimeException {}]
    }
    

    method buildingChase {allbinaryLayer cellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method getTrackingEvent {} {
        ::error [jexception RuntimeException {}]
    }
    

    method allStop {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isWaypointListEmptyOrOnlyTargets {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCurrentGeographicMapCellPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getTopLeftGeographicMapCellPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getCaptionAnimationHelper {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getWaypointBehavior {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getWaypointLogHelper {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getWaypoint2LogHelper {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getWaypointRunnableLogHelper {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGroupInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isDestroyed {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getSourceId {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.game.layer.NullPathFindingLayer} ::NullPathFindingLayer {::PathFindingLayerInterface}

namespace eval ::NullPathFindingLayer {
    variable NULL_PATH_FINDING_LAYERValue {}
    variable NULL_PATH_FINDING_LAYERSet 0
    proc staticGet_NULL_PATH_FINDING_LAYER {} {
        variable NULL_PATH_FINDING_LAYERValue
        variable NULL_PATH_FINDING_LAYERSet
        if {!$NULL_PATH_FINDING_LAYERSet} {
            set NULL_PATH_FINDING_LAYERSet 1
            set NULL_PATH_FINDING_LAYERValue [::NullPathFindingLayer new]
        }
        return $NULL_PATH_FINDING_LAYERValue
    }
    proc staticSet_NULL_PATH_FINDING_LAYER {value} {
        variable NULL_PATH_FINDING_LAYERValue
        variable NULL_PATH_FINDING_LAYERSet
        set NULL_PATH_FINDING_LAYERSet 1
        set NULL_PATH_FINDING_LAYERValue $value
    }
}


