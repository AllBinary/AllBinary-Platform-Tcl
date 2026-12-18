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
        my variable cellPositionsUtil layerCoveringCellPositionsUtil reusableOccupyingGeographicMapCellPositionList reusableSurroundingGeographicMapCellPositionList surroundingCircularIndexUtil layerInterface LIST occupyingGeographicMapCellPositionList surroundingGeographicMapCellPositionList
        set cellPositionsUtil {}
        set layerCoveringCellPositionsUtil {}
        set reusableOccupyingGeographicMapCellPositionList {}
        set reusableSurroundingGeographicMapCellPositionList {}
        set surroundingCircularIndexUtil {}
        set layerInterface {}
        set LIST {}
        set occupyingGeographicMapCellPositionList {}
        set surroundingGeographicMapCellPositionList {}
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
        my variable layerInterface occupyingGeographicMapCellPositionList surroundingGeographicMapCellPositionList
        my jset occupyingGeographicMapCellPositionList [[my jget layerCoveringCellPositionsUtil] getAllXY $geographicMapInterface $layerInterface [$layerInterface getXP] [$layerInterface getYP] [my jget reusableOccupyingGeographicMapCellPositionList]]
        my jset surroundingGeographicMapCellPositionList [[my jget cellPositionsUtil] getAllSurrounding $geographicMapInterface $occupyingGeographicMapCellPositionList [my jget reusableSurroundingGeographicMapCellPositionList]]
        [my jget surroundingCircularIndexUtil] setSize [$surroundingGeographicMapCellPositionList size]
    }
    

    method getOccupyingGeographicMapCellPositionList {} {
        return [my jget occupyingGeographicMapCellPositionList]
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        return [my jget surroundingGeographicMapCellPositionList]
    }
    

    method getNextSurroundingGeographicMapCellPosition {} {
        my variable surroundingCircularIndexUtil
        set geographicMapCellPosition [[my jget surroundingGeographicMapCellPositionList] get [$surroundingCircularIndexUtil getIndex]]
        $surroundingCircularIndexUtil next
        return $geographicMapCellPosition
    }
}
jregisterclass {org.allbinary.game.layer.GeographicMapCellPositionArea} ::GeographicMapCellPositionArea

namespace eval ::GeographicMapCellPositionArea {
}


