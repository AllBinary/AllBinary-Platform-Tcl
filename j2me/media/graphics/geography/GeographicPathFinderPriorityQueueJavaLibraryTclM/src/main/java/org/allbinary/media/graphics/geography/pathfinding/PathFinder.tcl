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
# package org.allbinary.media.graphics.geography.pathfinding
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicPathFinderBase}

if {[info object isa class ::PathFinder]} {
    oo::define ::PathFinder superclass ::GeographicPathFinderBase
} else {
oo::class create ::PathFinder {
    superclass ::GeographicPathFinderBase
}
}

oo::define ::PathFinder {
    method initDefaults_PathFinder {} {
        my variable logUtil basicArrayListUtil mathUtil openPriorityQueue closedSet geographicMapInterface costArray
        set logUtil {}
        set basicArrayListUtil {}
        set mathUtil {}
        set openPriorityQueue {}
        set closedSet {}
        set geographicMapInterface {}
        set costArray {}
    }
    method initFields_PathFinder {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        my jset mathUtil [::MathUtil::getInstance]
        my jset openPriorityQueue [::ABPriorityQueue new]
        my jset closedSet [::ABHashSet new]
        my jset geographicMapInterface [[::NullUtil::getInstance] jget NULL_OBJECT]
        my jset costArray [::PathFindingNodeCost::staticGet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY]
        return
    }

    constructor {} {
        my initDefaults_PathFinder
        next
        my initFields_PathFinder
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args geographicMapInterface
        my variable costArray
        my jset geographicMapInterface $geographicMapInterface
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        my jset costArray [jarrayof [$tiledLayer getColumns] {jarray [$tiledLayer getRows] {}}]
        set basicGeographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set node {}
        set sizeX [$costArray length]
        set sizeY [[$costArray get 0] length]
        for {set column 0} {[expr {$column < $sizeX}]} {jpostincr column 1} {
            for {set row 0} {[expr {$row < $sizeY}]} {jpostincr row 1} {
                set geographicMapCellType [$geographicMapInterface getCellTypeAt [$basicGeographicMapCellPositionFactory getAt $column $row]]
                set raceTrackGeographicMapCellType $geographicMapCellType
                set node [::PathFindingNodeCost new [[::NullUtil::getInstance] jget NULL_OBJECT] [$basicGeographicMapCellPositionFactory getAt $column $row] [::PathFindingNodeCostInfo new [$raceTrackGeographicMapCellType getTravelCost] [expr {-1}]]]
                {*}[$costArray rowCommand $column] set $row $node
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method searchTotalPath {startPathFindingNodeList endPathFindingNodeList totalPaths} {
        try {
            return [my search [$startPathFindingNodeList get 0] [$endPathFindingNodeList get 0]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "search" $e
            return [[my jget basicArrayListUtil] getImmutableInstance]
        }
    }
    

    method searchTotalPathN {startPathFindingNodeList endPathFindingNodeList totalPaths multipassState} {
        if {[expr {[$multipassState jget step] == 0}]} {
            $multipassState jpostinc step 1
        } elseif {[expr {[$multipassState jget step] == 1}]} {
            my searchStart [$startPathFindingNodeList get 0] [$endPathFindingNodeList get 0] $multipassState
        } elseif {[expr {[$multipassState jget step] == 2}]} {
            return [my searchN [$startPathFindingNodeList get 0] [$endPathFindingNodeList get 0] $multipassState]
        }
        return [[my jget basicArrayListUtil] getImmutableInstance]
    }
    

    method search {startPathFindingNode endPathFindingNode} {
        set list [my findPath [$startPathFindingNode jget geographicMapCellPosition] [$endPathFindingNode jget geographicMapCellPosition]]
        set pathList [::BasicArrayListD new]
        $pathList add $list
        return $pathList
    }
    

    method searchStart {startPathFindingNode endPathFindingNode multipassState} {
        my findPathStart [$startPathFindingNode jget geographicMapCellPosition] [$endPathFindingNode jget geographicMapCellPosition] $multipassState
    }
    

    method searchN {startPathFindingNode endPathFindingNode multipassState} {
        set list [my findPathEnd [$startPathFindingNode jget geographicMapCellPosition] [$endPathFindingNode jget geographicMapCellPosition] $multipassState]
        if {[expr {$list eq {}}]} {
            return [[my jget basicArrayListUtil] getImmutableInstance]
        }
        set pathList [::BasicArrayListD new]
        $pathList add $list
        $multipassState jset iteration 0
        $multipassState jset step 0
        return $pathList
    }
    

    method findPath {start target} {
        my variable mathUtil openPriorityQueue closedSet costArray
        $openPriorityQueue clear
        $closedSet clear
        set discoveryCalculation 0
        set node {}
        set targetColumn [$target getColumn]
        set targetRow [$target getRow]
        set sizeX [$costArray length]
        set sizeY [[$costArray get 0] length]
        for {set column 0} {[expr {$column < $sizeX}]} {jpostincr column 1} {
            for {set row 0} {[expr {$row < $sizeY}]} {jpostincr row 1} {
                set discoveryCalculation [jlong [expr {[$mathUtil abs [jint [expr {$column - $targetColumn}]]] + [$mathUtil abs [jint [expr {$row - $targetRow}]]]}]]
                set node [{*}[$costArray rowCommand $column] get $row]
                [$node jget pathFindingNodeCostInfoP] jset totalCostP 0
                [$node jget pathFindingNodeCostInfoP] jset costToEndP $discoveryCalculation
            }
        }
        set startNode [{*}[$costArray rowCommand [$start getColumn]] get [$start getRow]]
        $openPriorityQueue add $startNode
        set geographicMapInterface [my jget geographicMapInterface]
        set basicGeographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set targetNode [{*}[$costArray rowCommand [$target getColumn]] get [$target getRow]]
        set current {}
        while 1 {
            set current [$openPriorityQueue poll]
            $closedSet add $current
            if {[jequals $current $targetNode]} {
                return [my extractPath $start $current]
            }
            set neighbor {}
            set neighborInfo {}
            set calculatedCost 0
            for {set column [jint [expr {[[$current jget geographicMapCellPosition] getColumn] - 1}]]} {[expr {$column < [jint [expr {[[$current jget geographicMapCellPosition] getColumn] + 2}]]}]} {jpostincr column 1} {
                for {set row [jint [expr {[[$current jget geographicMapCellPosition] getRow] - 1}]]} {[expr {$row < [jint [expr {[[$current jget geographicMapCellPosition] getRow] + 2}]]}]} {jpostincr row 1} {
                    if {[expr {[expr {[expr {[expr {[expr {$column > 0}] && [expr {$row > 0}]}] && [expr {$column < [$allBinaryTiledLayer getColumns]}]}] && [expr {$row < [$allBinaryTiledLayer getRows]}]}] && [$geographicMapInterface isOnMap [$basicGeographicMapCellPositionFactory getAt $column $row]]}]} {
                        set neighbor [{*}[$costArray rowCommand $column] get $row]
                        if {[$closedSet contains $neighbor]} {
                            continue
                        }
                        set neighborInfo [$neighbor jget pathFindingNodeCostInfoP]
                        set calculatedCost [jlong [expr {[jlong [expr {[$neighborInfo jget costToEndP] + [$neighborInfo jget costFromStartP]}]] + [[$current jget pathFindingNodeCostInfoP] jget totalCostP]}]]
                        if {[expr {[expr {$calculatedCost < [$neighborInfo jget totalCostP]}] || [expr {![$openPriorityQueue contains $neighbor]}]}]} {
                            $neighborInfo jset totalCostP $calculatedCost
                            $neighbor jset parent $current
                            if {[expr {![$openPriorityQueue contains $neighbor]}]} {
                                if {[$geographicMapInterface isOfFourDirections [$current jget geographicMapCellPosition] [$neighbor jget geographicMapCellPosition]]} {
                                    $openPriorityQueue add $neighbor
                                }
                            }
                        }
                    }
                }
            }
            if {!([expr {![$openPriorityQueue isEmpty]}])} break
        }
        ::error [jexception RuntimeException {}]
    }
    

    method findPathStart {start target multipassState} {
        my variable mathUtil openPriorityQueue costArray
        $openPriorityQueue clear
        [my jget closedSet] clear
        set discoveryCalculation 0
        set node {}
        set targetColumn [$target getColumn]
        set targetRow [$target getRow]
        set sizeX [$costArray length]
        set sizeY [[$costArray get 0] length]
        for {set column 0} {[expr {$column < $sizeX}]} {jpostincr column 1} {
            for {set row 0} {[expr {$row < $sizeY}]} {jpostincr row 1} {
                set discoveryCalculation [jlong [expr {[$mathUtil abs [jint [expr {$column - $targetColumn}]]] + [$mathUtil abs [jint [expr {$row - $targetRow}]]]}]]
                set node [{*}[$costArray rowCommand $column] get $row]
                [$node jget pathFindingNodeCostInfoP] jset totalCostP 0
                [$node jget pathFindingNodeCostInfoP] jset costToEndP $discoveryCalculation
            }
        }
        set startNode [{*}[$costArray rowCommand [$start getColumn]] get [$start getRow]]
        $openPriorityQueue add $startNode
        $multipassState jpostinc step 1
    }
    

    method findPathEnd {start target multipassState} {
        my variable openPriorityQueue closedSet costArray
        set geographicMapInterface [my jget geographicMapInterface]
        set basicGeographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set targetNode [{*}[$costArray rowCommand [$target getColumn]] get [$target getRow]]
        set current {}
        set total 0
        while 1 {
            set current [$openPriorityQueue poll]
            $closedSet add $current
            if {[jequals $current $targetNode]} {
                return [my extractPath $start $current]
            }
            set neighbor {}
            set neighborInfo {}
            set calculatedCost 0
            for {set column [jint [expr {[[$current jget geographicMapCellPosition] getColumn] - 1}]]} {[expr {$column < [jint [expr {[[$current jget geographicMapCellPosition] getColumn] + 2}]]}]} {jpostincr column 1} {
                for {set row [jint [expr {[[$current jget geographicMapCellPosition] getRow] - 1}]]} {[expr {$row < [jint [expr {[[$current jget geographicMapCellPosition] getRow] + 2}]]}]} {jpostincr row 1} {
                    if {[expr {[expr {[expr {[expr {[expr {$column > 0}] && [expr {$row > 0}]}] && [expr {$column < [$allBinaryTiledLayer getColumns]}]}] && [expr {$row < [$allBinaryTiledLayer getRows]}]}] && [$geographicMapInterface isOnMap [$basicGeographicMapCellPositionFactory getAt $column $row]]}]} {
                        set neighbor [{*}[$costArray rowCommand $column] get $row]
                        if {[$closedSet contains $neighbor]} {
                            continue
                        }
                        set neighborInfo [$neighbor jget pathFindingNodeCostInfoP]
                        set calculatedCost [jlong [expr {[jlong [expr {[$neighborInfo jget costToEndP] + [$neighborInfo jget costFromStartP]}]] + [[$current jget pathFindingNodeCostInfoP] jget totalCostP]}]]
                        if {[expr {[expr {$calculatedCost < [$neighborInfo jget totalCostP]}] || [expr {![$openPriorityQueue contains $neighbor]}]}]} {
                            $neighborInfo jset totalCostP $calculatedCost
                            $neighbor jset parent $current
                            if {[expr {![$openPriorityQueue contains $neighbor]}]} {
                                if {[$geographicMapInterface isOfFourDirections [$current jget geographicMapCellPosition] [$neighbor jget geographicMapCellPosition]]} {
                                    $openPriorityQueue add $neighbor
                                }
                            }
                        }
                    }
                }
            }
            jpostincr total 1
            if {[expr {$total > 10}]} {
                return [[my jget basicArrayListUtil] getImmutableInstance]
            }
            if {!([expr {![$openPriorityQueue isEmpty]}])} break
        }
        ::error [jexception RuntimeException {}]
    }
    
    method extractPath {args} {
        if {[llength $args] == 2} {
            lassign $args start current
        set path [::BasicArrayListD new]
        while {[expr {[$current jget parent] != [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            $path add [$current jget geographicMapCellPosition]
            set current [$current jget parent]
        }
        $path add $start
        [my jget basicArrayListUtil] reverse $path
        return $path
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFinder} ::PathFinder

namespace eval ::PathFinder {
}


