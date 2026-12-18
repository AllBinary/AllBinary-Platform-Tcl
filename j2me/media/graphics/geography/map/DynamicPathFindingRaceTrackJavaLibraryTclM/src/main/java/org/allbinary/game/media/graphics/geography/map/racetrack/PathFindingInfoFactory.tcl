#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.media.graphics.geography.map.racetrack
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasePathFindingInfoFactory}

if {[info object isa class ::PathFindingInfoFactory]} {
    oo::define ::PathFindingInfoFactory superclass ::BasePathFindingInfoFactory
} else {
oo::class create ::PathFindingInfoFactory {
    superclass ::BasePathFindingInfoFactory
}
}

oo::define ::PathFindingInfoFactory {
    method initDefaults_PathFindingInfoFactory {} {
        my variable MAX_DIRECTIONS pathFindingInfo basicGeographicMapGraph basicGeographicMapPathFinder pathFinderGraphVisitorFactoryInterface
        set MAX_DIRECTIONS 0
        set pathFindingInfo {}
        set basicGeographicMapGraph {}
        set basicGeographicMapPathFinder {}
        set pathFinderGraphVisitorFactoryInterface {}
    }
    method initFields_PathFindingInfoFactory {} {
        my jset MAX_DIRECTIONS 4
        
        
        
        
        return
    }
    
    
    
    constructor {pathFinderGraphVisitorFactoryInterface max} {
        my initDefaults_PathFindingInfoFactory
        next
        my initFields_PathFindingInfoFactory
        set commonStrings [::CommonStrings::getInstance]
        ::PreLogUtil::put "Using Dynamic Path Finding" [self] [$commonStrings jget GET_INSTANCE]
        my jset basicGeographicMapPathFinder [::BasicGeographicMapPathFinder new $max]
        my jset pathFindingInfo [::PathFindingInfo new [::PathFindingNodeCostInfoFactory new $max] [::BasicArrayListS new 1] [::BasicArrayListS new 1]]
        my jset basicGeographicMapGraph [::BasicGeographicMapGraph new [[my jget pathFindingInfo] getPathFindingNodeCostInfoFactoryInterface]]
        my jset pathFinderGraphVisitorFactoryInterface $pathFinderGraphVisitorFactoryInterface
    }
    

    method getInstancePathFindingInfo {geographicMapInterface mapArray} {
        my variable basicGeographicMapPathFinder
        set pathFindingInfo [::PathFindingInfo new [[my jget pathFindingInfo] getPathFindingNodeCostInfoFactoryInterface] [::BasicArrayListS new 1] [::BasicArrayListS new 1]]
        [::RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance] init
        my init $geographicMapInterface $pathFindingInfo $mapArray
        $basicGeographicMapPathFinder init $geographicMapInterface [my jget basicGeographicMapGraph] [[my jget pathFinderGraphVisitorFactoryInterface] getInstance $geographicMapInterface]
        $pathFindingInfo setPathFinder $basicGeographicMapPathFinder
        return $pathFindingInfo
    }
    
    method init {args} {
        if {[llength $args] == 3} {
            lassign $args geographicMapInterface pathFindingInfo mapArray
        my [jsupermethod [self class] init] $geographicMapInterface $pathFindingInfo $mapArray
        my buildPathFindingNodes $geographicMapInterface $pathFindingInfo $mapArray
            return
        }
        return [next {*}$args]
    }
    

    method buildPathFindingNodesForCellPosition {geographicMapInterface pathFindingInfo mapArray cellPosition} {
        set geographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set cellTypeId [{*}[$mapArray rowCommand [$cellPosition getRow]] get [$cellPosition getColumn]]
        set geographicMapCellType [[::GeographicMapCellTypeFactory::getInstance] get [$geographicMapInterface getCellTypeFromMapCellTypeInt $cellTypeId]]
        set raceTrackGeographicMapCellType $geographicMapCellType
        set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set pathFindingNodeCostInfoFactoryInterface [$pathFindingInfo getPathFindingNodeCostInfoFactoryInterface]
        set basicGeographicMapUtil [::BasicGeographicMapUtil::getInstance]
        set row 0
        set column 0
        set goingToGeographicMapCellPosition {}
        set costFromStart 0
        set costToEnd 0
        for {set index 0} {[expr {$index < [my jget MAX_DIRECTIONS]}]} {jpostincr index 1} {
            set row [$basicGeographicMapUtil getBorderingRow $index $cellPosition]
            set column [$basicGeographicMapUtil getBorderingColumn $index $cellPosition]
            if {[expr {[expr {[expr {[expr {$row < [$allBinaryTiledLayer getRows]}] && [expr {$column < [$allBinaryTiledLayer getColumns]}]}] && [expr {$row >= 0}]}] && [expr {$column >= 0}]}]} {
                set goingToGeographicMapCellPosition [$geographicMapCellPositionFactory getAt $column $row]
                set costFromStart [$raceTrackGeographicMapCellType getTravelCost]
                set costToEnd $costFromStart
                $pathFindingNodeCostInfoFactoryInterface create $geographicMapInterface $goingToGeographicMapCellPosition $cellPosition $costFromStart $costToEnd
            }
        }
    }
    

    method buildPathFindingNodes {geographicMapInterface pathFindingInfo mapArray} {
        set geographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set totalColumns [$allBinaryTiledLayer getColumns]
        set totalRows [$allBinaryTiledLayer getRows]
        for {set column 0} {[expr {$column < $totalColumns}]} {jpostincr column 1} {
            for {set row 0} {[expr {$row < $totalRows}]} {jpostincr row 1} {
                my buildPathFindingNodesForCellPosition $geographicMapInterface $pathFindingInfo $mapArray [$geographicMapCellPositionFactory getAt $column $row]
            }
        }
    }
}
jregisterclass {org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory} ::PathFindingInfoFactory

namespace eval ::PathFindingInfoFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue {}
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
        return [::PathFindingInfoFactory::staticGet_instance]
    }
    proc initMax {max} {
        ::PathFindingInfoFactory::staticSet_instance [::PathFindingInfoFactory new [::SimplePathFinderGraphVisitorFactory new 1 1 [::Integer::staticGet_MAX_VALUE]] $max]
    }
}


