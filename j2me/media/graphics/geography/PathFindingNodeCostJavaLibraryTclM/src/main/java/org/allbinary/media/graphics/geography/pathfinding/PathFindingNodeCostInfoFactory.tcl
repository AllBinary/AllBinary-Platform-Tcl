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
# package org.allbinary.media.graphics.geography.pathfinding
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PathFindingNodeCostInfoFactoryBase}

if {[info object isa class ::PathFindingNodeCostInfoFactory]} {
    oo::define ::PathFindingNodeCostInfoFactory superclass ::PathFindingNodeCostInfoFactoryBase
} else {
oo::class create ::PathFindingNodeCostInfoFactory {
    superclass ::PathFindingNodeCostInfoFactoryBase
}
}

oo::define ::PathFindingNodeCostInfoFactory {
    method initFields_PathFindingNodeCostInfoFactory {} {
        my jset pathFindingNodeCostInfoAdjacencyList {}
        
        return
    }
    

    constructor {max} {
        next
        my initFields_PathFindingNodeCostInfoFactory
        my jset pathFindingNodeCostInfoAdjacencyList [jarrayof $max {jarray $max {}}]
    }
    

    method create {geographicMapInterface goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd} {
        my getInstance $goingToGeographicMapCellPosition $geographicMapCellPosition $costFromStart $costToEnd
    }
    

    method getInstance {goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd} {
        set pathFindingNodeCostInfo [my getInstance $goingToGeographicMapCellPosition $geographicMapCellPosition]
        if {[expr {$pathFindingNodeCostInfo eq {}}]} {
            set pathFindingNodeCostInfo [::PathFindingNodeCostInfo new $costFromStart $costToEnd]
            $pathFindingNodeCostInfo setCalculatedTotalCost
            [[my jget pathFindingNodeCostInfoAdjacencyList] get [$geographicMapCellPosition getId]] set [$goingToGeographicMapCellPosition getId] $pathFindingNodeCostInfo
        } else {
            $pathFindingNodeCostInfo setCostFromStart $costFromStart
            $pathFindingNodeCostInfo setCostToEnd $costToEnd
            $pathFindingNodeCostInfo setCalculatedTotalCost
        }
        return $pathFindingNodeCostInfo
    }
    

    method getInstance {goingToFromGeographicMapCellPosition geographicMapCellPosition} {
        return [[[my jget pathFindingNodeCostInfoAdjacencyList] get [$geographicMapCellPosition getId]] get [$goingToFromGeographicMapCellPosition getId]]
    }
    

    method getTotalCost {geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition} {
        return [[my getInstance $comingFromGeographicMapCellPosition $geographicMapCellPosition] jget totalCostP]
    }
}

namespace eval ::PathFindingNodeCostInfoFactory {
}


