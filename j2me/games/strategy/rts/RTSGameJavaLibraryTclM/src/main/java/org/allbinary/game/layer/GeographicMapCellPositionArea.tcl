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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellPositionAreaBase}

if {[info object isa class ::GeographicMapCellPositionArea]} {
    oo::define ::GeographicMapCellPositionArea superclass ::GeographicMapCellPositionAreaBase
} else {
oo::class create ::GeographicMapCellPositionArea {
    superclass ::GeographicMapCellPositionAreaBase
}
}

oo::define ::GeographicMapCellPositionArea {
    method initDefaults_GeographicMapCellPositionArea {} {
        my jset cellPositionsUtil {}
        my jset layerCoveringCellPositionsUtil {}
        my jset reusableOccupyingGeographicMapCellPositionList {}
        my jset reusableSurroundingGeographicMapCellPositionList {}
        my jset surroundingCircularIndexUtil {}
        my jset layerInterface {}
        my jset LIST {}
        my jset occupyingGeographicMapCellPositionList {}
        my jset surroundingGeographicMapCellPositionList {}
    }
    method initFields_GeographicMapCellPositionArea {} {
        my jset cellPositionsUtil [::CellPositionsUtil::getInstance]
        my jset layerCoveringCellPositionsUtil [::LayerCoveringCellPositionsUtil::getInstance]
        my jset reusableOccupyingGeographicMapCellPositionList [::BasicArrayListS new 4]
        my jset reusableSurroundingGeographicMapCellPositionList [::BasicArrayListS new 12]
        my jset surroundingCircularIndexUtil [::CircularIndexUtil::createInstance 0]
        
        my jset LIST [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        my jset occupyingGeographicMapCellPositionList [my jget LIST]
        my jset surroundingGeographicMapCellPositionList [my jget LIST]
        return
    }
    
    constructor {layerInterface} {
        my initDefaults_GeographicMapCellPositionArea
        next
        my initFields_GeographicMapCellPositionArea
        my jset layerInterface $layerInterface
    }
    

    method update {geographicMapInterface} {
        my jset occupyingGeographicMapCellPositionList [[my jget layerCoveringCellPositionsUtil] getAllXY $geographicMapInterface [my jget layerInterface] [[my jget layerInterface] getXP] [[my jget layerInterface] getYP] [my jget reusableOccupyingGeographicMapCellPositionList]]
        my jset surroundingGeographicMapCellPositionList [[my jget cellPositionsUtil] getAllSurrounding $geographicMapInterface [my jget occupyingGeographicMapCellPositionList] [my jget reusableSurroundingGeographicMapCellPositionList]]
        [my jget surroundingCircularIndexUtil] setSize [[my jget surroundingGeographicMapCellPositionList] size]
    }
    

    method getOccupyingGeographicMapCellPositionList {} {
        return [my jget occupyingGeographicMapCellPositionList]
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        return [my jget surroundingGeographicMapCellPositionList]
    }
    

    method getNextSurroundingGeographicMapCellPosition {} {
        set geographicMapCellPosition [[my jget surroundingGeographicMapCellPositionList] get [[my jget surroundingCircularIndexUtil] getIndex]]
        [my jget surroundingCircularIndexUtil] next
        return $geographicMapCellPosition
    }
}
jregisterclass {org.allbinary.game.layer.GeographicMapCellPositionArea} ::GeographicMapCellPositionArea

namespace eval ::GeographicMapCellPositionArea {
}


