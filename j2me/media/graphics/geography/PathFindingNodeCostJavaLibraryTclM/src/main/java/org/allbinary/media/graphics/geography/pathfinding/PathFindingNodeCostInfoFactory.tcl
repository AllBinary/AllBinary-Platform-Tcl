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
    method initDefaults_PathFindingNodeCostInfoFactory {} {
        my variable pathFindingNodeCostInfoAdjacencyList
        set pathFindingNodeCostInfoAdjacencyList {}
    }
    method initFields_PathFindingNodeCostInfoFactory {} {
        
        return
    }
    
    constructor {max} {
        my initDefaults_PathFindingNodeCostInfoFactory
        next
        my jset pathFindingNodeCostInfoAdjacencyList [jarrayof $max {jarray $max {}}]
    }
    

    method create {geographicMapInterface goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd} {
        my getInstance $goingToGeographicMapCellPosition $geographicMapCellPosition $costFromStart $costToEnd
    }
    
    method getInstance {args} {
        if {[llength $args] == 4} {
            lassign $args goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd
        set pathFindingNodeCostInfo [my getInstance $goingToGeographicMapCellPosition $geographicMapCellPosition]
        if {[expr {$pathFindingNodeCostInfo eq {}}]} {
            set pathFindingNodeCostInfo [::PathFindingNodeCostInfo new $costFromStart $costToEnd]
            $pathFindingNodeCostInfo setCalculatedTotalCost
            {*}[[my jget pathFindingNodeCostInfoAdjacencyList] rowCommand [$geographicMapCellPosition getId]] set [$goingToGeographicMapCellPosition getId] $pathFindingNodeCostInfo
        } else {
            $pathFindingNodeCostInfo setCostFromStart $costFromStart
            $pathFindingNodeCostInfo setCostToEnd $costToEnd
            $pathFindingNodeCostInfo setCalculatedTotalCost
        }
        return $pathFindingNodeCostInfo
            return
        }
        if {[llength $args] == 2} {
            lassign $args goingToFromGeographicMapCellPosition geographicMapCellPosition
        return [{*}[[my jget pathFindingNodeCostInfoAdjacencyList] rowCommand [$geographicMapCellPosition getId]] get [$goingToFromGeographicMapCellPosition getId]]
            return
        }
        return [next {*}$args]
    }
    
    

    method getTotalCost {geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition} {
        return [[my getInstance $comingFromGeographicMapCellPosition $geographicMapCellPosition] jget totalCostP]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory} ::PathFindingNodeCostInfoFactory

namespace eval ::PathFindingNodeCostInfoFactory {
}


