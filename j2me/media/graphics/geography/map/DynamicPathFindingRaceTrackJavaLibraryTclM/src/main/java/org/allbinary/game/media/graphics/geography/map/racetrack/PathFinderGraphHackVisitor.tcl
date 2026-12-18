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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasePathFinderGraphVisitor}

if {[info object isa class ::PathFinderGraphHackVisitor]} {
    oo::define ::PathFinderGraphHackVisitor superclass ::BasePathFinderGraphVisitor
} else {
oo::class create ::PathFinderGraphHackVisitor {
    superclass ::BasePathFinderGraphVisitor
}
}

oo::define ::PathFinderGraphHackVisitor {
    method initDefaults_PathFinderGraphHackVisitor {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PathFinderGraphHackVisitor {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {geographicMapInterface edgeMinimum minPathWeight maxPathWeight} {
        my initDefaults_PathFinderGraphHackVisitor
        next $geographicMapInterface $edgeMinimum $minPathWeight $maxPathWeight
        my initFields_PathFinderGraphHackVisitor
    }
    
    method visit {args} {
        if {[llength $args] == 3} {
            lassign $args graph startPathFindingNodeList endPathFindingNodeList
        my fixStart $graph $startPathFindingNodeList
        my fixEnd $graph $endPathFindingNodeList
        my fixOverPassEdges $graph
            return
        }
        return [next {*}$args]
    }
    

    method fixStart {graph startPathFindingNodeList} {
        set geographicMapCellPositionFactory [[my jget geographicMapInterface] getGeographicMapCellPositionFactory]
        set tiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        for {set index [jint [expr {[$startPathFindingNodeList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set startPathFindingNode [$startPathFindingNodeList get $index]
            set geographicMapCellPosition [$startPathFindingNode jget geographicMapCellPosition]
            set column [$geographicMapCellPosition getColumn]
            set row [$geographicMapCellPosition getRow]
            set nextRow [jint [expr {$row + 1}]]
            if {[$tiledLayer isOnTileLayer $column $nextRow]} {
                set geographicMapCellPositionNeighbor [$geographicMapCellPositionFactory getAt $column $nextRow]
                $graph removeEdge $geographicMapCellPosition $geographicMapCellPositionNeighbor
            }
        }
    }
    

    method fixEnd {graph endPathFindingNodeList} {
        set geographicMapCellPositionFactory [[my jget geographicMapInterface] getGeographicMapCellPositionFactory]
        set tiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        for {set index [jint [expr {[$endPathFindingNodeList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set endPathFindingNode [$endPathFindingNodeList get $index]
            set geographicMapCellPosition [$endPathFindingNode jget geographicMapCellPosition]
            $graph addVertex $geographicMapCellPosition
            set column [$geographicMapCellPosition getColumn]
            set row [$geographicMapCellPosition getRow]
            set nextRow [jint [expr {$row + 1}]]
            if {[$tiledLayer isOnTileLayer $column $nextRow]} {
                set geographicMapCellPositionNeighbor [$geographicMapCellPositionFactory getAt $column $nextRow]
                $graph addEdge $geographicMapCellPosition $geographicMapCellPositionNeighbor
            }
        }
    }
    

    method fixOverPassEdges {graph} {
        set geographicMapCellPositionFactory [[my jget geographicMapInterface] getGeographicMapCellPositionFactory]
        set raceTrackGeographicMap [my jget geographicMapInterface]
        set CellPositionArray [[$raceTrackGeographicMap getRaceTrackData] getOverPassGeographicMapCellPositionArray]
        for {set index [jint [expr {[$CellPositionArray length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set overPassGeographicMapCellPosition [$CellPositionArray get $index]
            [my jget logUtil] putF [string cat [string cat [string cat "Fixing Over Pass: " [jstr [$overPassGeographicMapCellPosition getColumn]]] ", "] [jstr [$overPassGeographicMapCellPosition getRow]]] [self] "fixOverPassEdges"
            set underPassGeographicMapCellPosition [$geographicMapCellPositionFactory getAt [$overPassGeographicMapCellPosition getColumn] [$overPassGeographicMapCellPosition getRow]]
            set rightUnderPassGeographicMapCellPosition [$geographicMapCellPositionFactory getAt [jint [expr {[$overPassGeographicMapCellPosition getColumn] + 1}]] [$overPassGeographicMapCellPosition getRow]]
            set leftUnderPassGeographicMapCellPosition [$geographicMapCellPositionFactory getAt [jint [expr {[$overPassGeographicMapCellPosition getColumn] - 1}]] [$overPassGeographicMapCellPosition getRow]]
            $graph removeEdge $underPassGeographicMapCellPosition $rightUnderPassGeographicMapCellPosition
            $graph removeEdge $underPassGeographicMapCellPosition $leftUnderPassGeographicMapCellPosition
            $graph addVertex $overPassGeographicMapCellPosition
            $graph addEdge $overPassGeographicMapCellPosition $rightUnderPassGeographicMapCellPosition
            $graph addEdge $overPassGeographicMapCellPosition $leftUnderPassGeographicMapCellPosition
        }
    }
    

    method fixPath {startPathFindingNodeList endPathFindingNodeList pathList} {
        for {set index [jint [expr {[$startPathFindingNodeList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set endPathFindingNode [$endPathFindingNodeList get $index]
            set startPathFindingNode [$startPathFindingNodeList get $index]
            if {[[::BasicGeographicMapUtil::getInstance] isSameCellPosition [$startPathFindingNode jget geographicMapCellPosition] [$endPathFindingNode jget geographicMapCellPosition]]} {
                if {[$pathList remove [$endPathFindingNode jget geographicMapCellPosition]]} {
                    $pathList remove [$startPathFindingNode jget geographicMapCellPosition]
                    $pathList addAt 0 [$startPathFindingNode jget geographicMapCellPosition]
                }
            }
        }
        my removeOverPassEdges $pathList
    }
    

    method removeOverPassEdges {pathList} {
        set geographicMapCellPositionFactory [[my jget geographicMapInterface] getGeographicMapCellPositionFactory]
        set raceTrackGeographicMap [my jget geographicMapInterface]
        set CellPositionArray [[$raceTrackGeographicMap getRaceTrackData] getOverPassGeographicMapCellPositionArray]
        for {set index [jint [expr {[$CellPositionArray length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set overPassGeographicMapCellPosition [$CellPositionArray get $index]
            set underPassGeographicMapCellPosition [$geographicMapCellPositionFactory getAt [$overPassGeographicMapCellPosition getColumn] [$overPassGeographicMapCellPosition getRow]]
            set indexOf [$pathList indexOf $overPassGeographicMapCellPosition]
            if {[expr {$indexOf != [expr {-1}]}]} {
                $pathList set $indexOf $underPassGeographicMapCellPosition
            }
        }
    }
    

    method isValid {graphPath} {
        if {[expr {[expr {[expr {[[$graphPath getEdgeList] size] > [my jget edgeMinimum]}] && [expr {[$graphPath getWeight] < [my jget maxPathWeight]}]}] && [expr {[$graphPath getWeight] > [my jget minPathWeight]}]}]} {
            return true
        } else {
            return false
        }
    }
}
jregisterclass {org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor} ::PathFinderGraphHackVisitor

namespace eval ::PathFinderGraphHackVisitor {
}


