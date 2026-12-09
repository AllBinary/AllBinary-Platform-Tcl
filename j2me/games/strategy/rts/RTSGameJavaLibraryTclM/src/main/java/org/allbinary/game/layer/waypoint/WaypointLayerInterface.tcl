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
# package org.allbinary.game.layer.waypoint

if {[info object isa class ::WaypointLayerInterface]} {
    oo::define ::WaypointLayerInterface superclass ::JObject
} else {
oo::class create ::WaypointLayerInterface {
    superclass ::JObject
}
}

oo::define ::WaypointLayerInterface {
    method initDefaults_WaypointLayerInterface {} {
    }
    method initFields_WaypointLayerInterface {} {
        return
    }
    

    method init {geographicMapCellHistory geographicMapCellPositionBasicArrayList} {
        ::error [jexception AbstractMethodError init]
    }
    

    method getMoveOutOfBuildAreaPath {geographicMapCellPosition} {
        ::error [jexception AbstractMethodError getMoveOutOfBuildAreaPath]
    }
    

    method setClosestGeographicMapCellHistory {pathsList} {
        ::error [jexception AbstractMethodError setClosestGeographicMapCellHistory]
    }
    

    method teleportTo {geographicMapCellPosition} {
        ::error [jexception AbstractMethodError teleportTo]
    }
    

    method setLoad {resource} {
        ::error [jexception AbstractMethodError setLoad]
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        ::error [jexception AbstractMethodError getSurroundingGeographicMapCellPositionList]
    }
    

    method isSelected {} {
        ::error [jexception AbstractMethodError isSelected]
    }
    

    method shouldAddWaypointFromBuilding {} {
        ::error [jexception AbstractMethodError shouldAddWaypointFromBuilding]
    }
    

    method isShowMoreCaptionStates {} {
        ::error [jexception AbstractMethodError isShowMoreCaptionStates]
    }
    

    method trackTo {reason} {
        ::error [jexception AbstractMethodError trackTo]
    }
    

    method trackToDXY {dx dy} {
        ::error [jexception AbstractMethodError trackToDXY]
    }
    

    method buildingChase {allbinaryLayer cellPosition} {
        ::error [jexception AbstractMethodError buildingChase]
    }
    

    method getTrackingEvent {} {
        ::error [jexception AbstractMethodError getTrackingEvent]
    }
    

    method allStop {} {
        ::error [jexception AbstractMethodError allStop]
    }
    

    method isWaypointListEmptyOrOnlyTargets {} {
        ::error [jexception AbstractMethodError isWaypointListEmptyOrOnlyTargets]
    }
    

    method getCurrentGeographicMapCellPosition {} {
        ::error [jexception AbstractMethodError getCurrentGeographicMapCellPosition]
    }
    

    method getTopLeftGeographicMapCellPosition {} {
        ::error [jexception AbstractMethodError getTopLeftGeographicMapCellPosition]
    }
    

    method getCaptionAnimationHelper {} {
        ::error [jexception AbstractMethodError getCaptionAnimationHelper]
    }
    

    method getWaypointBehavior {} {
        ::error [jexception AbstractMethodError getWaypointBehavior]
    }
    

    method getWaypointLogHelper {} {
        ::error [jexception AbstractMethodError getWaypointLogHelper]
    }
    

    method getWaypoint2LogHelper {} {
        ::error [jexception AbstractMethodError getWaypoint2LogHelper]
    }
    

    method getWaypointRunnableLogHelper {} {
        ::error [jexception AbstractMethodError getWaypointRunnableLogHelper]
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointLayerInterface} ::WaypointLayerInterface

namespace eval ::WaypointLayerInterface {
}


