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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::CellPositionsUtil]} {
    oo::define ::CellPositionsUtil superclass ::JObject
} else {
oo::class create ::CellPositionsUtil {
    superclass ::JObject
}
}

oo::define ::CellPositionsUtil {
    method initDefaults_CellPositionsUtil {} {
        my variable reusableSingleThreadedSurroundingList surroundArray
        set reusableSingleThreadedSurroundingList {}
        set surroundArray {}
    }
    method initFields_CellPositionsUtil {} {
        my jset reusableSingleThreadedSurroundingList [::BasicArrayListS new 8]
        my jset surroundArray [jarrayfrom [list [jarrayfrom [list [expr {-1}] [expr {-1}]] {INT}] [jarrayfrom [list 0 [expr {-1}]] {INT}] [jarrayfrom [list 1 [expr {-1}]] {INT}] [jarrayfrom [list [expr {-1}] 1] {INT}] [jarrayfrom [list 0 1] {INT}] [jarrayfrom [list 1 1] {INT}] [jarrayfrom [list 1 0] {INT}] [jarrayfrom [list [expr {-1}] 0] {INT}]] {INT}]
        return
    }

    constructor {} {
        my initDefaults_CellPositionsUtil
        next
        my initFields_CellPositionsUtil
    }
    
    

    method getAll {geographicMapInterface topRightGeographicMapCellPosition columns rows reusableList} {
        $reusableList clear
        set geographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set lastColumn [jint [expr {[$topRightGeographicMapCellPosition getColumn] + $columns}]]
        set lastRow [jint [expr {[$topRightGeographicMapCellPosition getRow] + $rows}]]
        if {[expr {[expr {[expr {$columns > 1}] && [expr {$lastColumn > [[$geographicMapInterface getAllBinaryTiledLayer] getColumns]}]}] || [expr {[expr {$rows > 1}] && [expr {$lastRow > [[$geographicMapInterface getAllBinaryTiledLayer] getRows]}]}]}]} {
            return $reusableList
        }
        for {set rowIndex 0} {[expr {$rowIndex < $rows}]} {jpostincr rowIndex 1} {
            for {set columnIndex 0} {[expr {$columnIndex < $columns}]} {jpostincr columnIndex 1} {
                set geographicMapCellPosition [$geographicMapCellPositionFactory getAt [jint [expr {[$topRightGeographicMapCellPosition getColumn] + $columnIndex}]] [jint [expr {[$topRightGeographicMapCellPosition getRow] + $rowIndex}]]]
                $reusableList add $geographicMapCellPosition
            }
        }
        return $reusableList
    }
    

    method getAllSurrounding {geographicMapInterface occupyList reusableList} {
        $reusableList clear
        for {set index [jint [expr {[$occupyList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set layerGeographicMapCellPosition [$occupyList get $index]
            set surroundingGeographicMapCellPositionList [my getAllSurroundingAt $geographicMapInterface $layerGeographicMapCellPosition [my jget reusableSingleThreadedSurroundingList]]
            for {set index2 [jint [expr {[$surroundingGeographicMapCellPositionList size] - 1}]]} {[expr {$index2 >= 0}]} {jpostincr index2 -1} {
                set geographicMapCellPosition [$surroundingGeographicMapCellPositionList get $index2]
                if {[expr {[expr {![$reusableList contains $geographicMapCellPosition]}] && [expr {![$occupyList contains $geographicMapCellPosition]}]}]} {
                    $reusableList add $geographicMapCellPosition
                }
            }
        }
        return $reusableList
    }
    

    method getAllSurroundingAt {geographicMapInterface layerGeographicMapCellPosition reusableSurroundingList} {
        my variable surroundArray
        $reusableSurroundingList clear
        set geographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set row 0
        set column 0
        for {set index 0} {[expr {$index < 8}]} {jpostincr index 1} {
            set column [expr {[$layerGeographicMapCellPosition getColumn] + [{*}[$surroundArray rowCommand $index] get 0]}]
            set row [expr {[$layerGeographicMapCellPosition getRow] + [{*}[$surroundArray rowCommand $index] get 1]}]
            if {[$tiledLayer isOnTileLayer $column $row]} {
                set geographicMapCellPosition [$geographicMapCellPositionFactory getAt $column $row]
                $reusableSurroundingList add $geographicMapCellPosition
            }
        }
        return $reusableSurroundingList
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.CellPositionsUtil} ::CellPositionsUtil

namespace eval ::CellPositionsUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CellPositionsUtil new]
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
        return [::CellPositionsUtil::staticGet_instance]
    }
}


