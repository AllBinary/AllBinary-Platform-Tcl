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

#1.4.2
if {[info object isa class ::PathFindingInfoFactory]} {
    oo::define ::PathFindingInfoFactory superclass ::BasePathFindingInfoFactory
} else {
oo::class create ::PathFindingInfoFactory {
    superclass ::BasePathFindingInfoFactory
}
}

oo::define ::PathFindingInfoFactory {
    method initDefaults_PathFindingInfoFactory {} {
        my variable pathFindingInfo pathFinder
        set pathFindingInfo {}
        set pathFinder {}
    }
    method initFields_PathFindingInfoFactory {} {
        
        
        return
    }
    
    
    
    constructor {} {
        my initDefaults_PathFindingInfoFactory
        next
        my jset pathFindingInfo [::PathFindingInfo new [::PathFindingNodeCostInfoFactory new [::PathFindingInfoFactory::staticGet_MAX]] [::BasicArrayListS new 1] [::BasicArrayListS new 1]]
        my jset pathFinder [::PathFinder new]
    }
    

    method getInstancePathFindingInfo {geographicMapInterface mapArray} {
        my variable pathFinder
        set pathFindingInfo [::PathFindingInfo new [[my jget pathFindingInfo] getPathFindingNodeCostInfoFactoryInterface] [::BasicArrayListS new 1] [::BasicArrayListS new 1]]
        [::RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance] init
        my init $geographicMapInterface $pathFindingInfo $mapArray
        $pathFinder init $geographicMapInterface
        $pathFindingInfo setPathFinder $pathFinder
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
            set instanceValue [::PathFindingInfoFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable MAXValue {}
    variable MAXSet 0
    proc staticGet_MAX {} {
        variable MAXValue
        variable MAXSet
        if {!$MAXSet} {
            set MAXSet 1
            set MAXValue 32768
        }
        return $MAXValue
    }
    proc staticSet_MAX {value} {
        variable MAXValue
        variable MAXSet
        set MAXSet 1
        set MAXValue $value
    }
    proc getInstance {} {
        return [::PathFindingInfoFactory::staticGet_instance]
    }
    proc initMax {max} {
        ::PathFindingInfoFactory::staticSet_MAX $max
    }
}


