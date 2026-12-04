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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SimpleGeographicMap}

if {[info object isa class ::BasicGeographicMap]} {
    oo::define ::BasicGeographicMap superclass ::SimpleGeographicMap
} else {
oo::class create ::BasicGeographicMap {
    superclass ::SimpleGeographicMap
}
}

oo::define ::BasicGeographicMap {
    method initFields_BasicGeographicMap {} {
        my jset mathUtil {}
        my jset geographicMapCellPositionFactory {}
        my jset geographicMapCellPositionFactoryInterface {}
        my jset geographicMapCellTypeFactory {}
        my jset mathUtil [::MathUtil::getInstance]
        
        
        
        return
    }
    

    constructor {id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory} {
        next $id $name $cellTypeIdToGeographicMapCellType $tiledLayer $foregroundBasicColor $backgroundBasicColor
        my initFields_BasicGeographicMap
        my jset geographicMapCellPositionFactoryInterface $geographicMapCellPositionFactoryInterface
        my jset geographicMapCellPositionFactory [$geographicMapCellPositionBaseFactory getInstance [self]]
        my jset geographicMapCellTypeFactory $geographicMapCellTypeFactory
    }
    

    method getCellPosition {direction oldGeographicMapCellPosition} {
        set switchSelector $direction
        if {$switchSelector == 0} {
                return [[my jget geographicMapCellPositionFactory] getAt [expr {[$oldGeographicMapCellPosition getColumn] - 1}] [$oldGeographicMapCellPosition getRow]]
        } elseif {$switchSelector == 1} {
                return [[my jget geographicMapCellPositionFactory] getAt [expr {[$oldGeographicMapCellPosition getColumn] + 1}] [$oldGeographicMapCellPosition getRow]]
        } elseif {$switchSelector == 2} {
                return [[my jget geographicMapCellPositionFactory] getAt [$oldGeographicMapCellPosition getColumn] [expr {[$oldGeographicMapCellPosition getRow] - 1}]]
        } elseif {$switchSelector == 3} {
                return [[my jget geographicMapCellPositionFactory] getAt [$oldGeographicMapCellPosition getColumn] [expr {[$oldGeographicMapCellPosition getRow] + 1}]]
        } else {
                error [jexception Exception "Only Four Directions"]
        }
    }
    

    method getCellPositionNoThrow {direction oldGeographicMapCellPosition} {
        set switchSelector $direction
        if {$switchSelector == 0} {
                if {[expr {[expr {[$oldGeographicMapCellPosition getColumn] - 1}] >= 0}]} {
                    return [[my jget geographicMapCellPositionFactory] getAt [expr {[$oldGeographicMapCellPosition getColumn] - 1}] [$oldGeographicMapCellPosition getRow]]
                } else {
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                }
        } elseif {$switchSelector == 1} {
                if {[expr {[expr {[$oldGeographicMapCellPosition getColumn] + 1}] < [[my getAllBinaryTiledLayer] getColumns]}]} {
                    return [[my jget geographicMapCellPositionFactory] getAt [expr {[$oldGeographicMapCellPosition getColumn] + 1}] [$oldGeographicMapCellPosition getRow]]
                } else {
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                }
        } elseif {$switchSelector == 2} {
                if {[expr {[expr {[$oldGeographicMapCellPosition getRow] - 1}] >= 0}]} {
                    return [[my jget geographicMapCellPositionFactory] getAt [$oldGeographicMapCellPosition getColumn] [expr {[$oldGeographicMapCellPosition getRow] - 1}]]
                } else {
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                }
        } elseif {$switchSelector == 3} {
                if {[expr {[expr {[$oldGeographicMapCellPosition getRow] + 1}] < [[my getAllBinaryTiledLayer] getRows]}]} {
                    return [[my jget geographicMapCellPositionFactory] getAt [$oldGeographicMapCellPosition getColumn] [expr {[$oldGeographicMapCellPosition getRow] + 1}]]
                } else {
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                }
        } else {
                return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        }
    }
    

    method isOfFourDirections {oldGeographicMapCellPosition newGeographicMapCellPosition} {
        for {set index 0} {[expr {$index < 4}]} {jpostincr index 1} {
            if {[expr {$newGeographicMapCellPosition eq [my getCellPositionNoThrow $index $oldGeographicMapCellPosition]}]} {
                return true
            }
        }
        return false
    }
    

    method getCellPositionAtXY {x y} {
        set allBinaryTiledLayer [my getAllBinaryTiledLayer]
        set i_column [[my jget mathUtil] abs [expr {$x / [$allBinaryTiledLayer getCellHeight]}]]
        set i_row [[my jget mathUtil] abs [expr {$y / [$allBinaryTiledLayer getCellWidth]}]]
        return [[my jget geographicMapCellPositionFactory] getAt $i_column $i_row]
    }
    

    method getCellPositionAtXYNoThrow {x y} {
        set allBinaryTiledLayer [my getAllBinaryTiledLayer]
        set i_column [[my jget mathUtil] abs [expr {$x / [$allBinaryTiledLayer getCellHeight]}]]
        set i_row [[my jget mathUtil] abs [expr {$y / [$allBinaryTiledLayer getCellWidth]}]]
        if {[expr {[expr {[$allBinaryTiledLayer getColumns] > $i_column}] && [expr {[$allBinaryTiledLayer getRows] > $i_row}]}]} {
            try {
                return [[my jget geographicMapCellPositionFactory] getAt $i_column $i_row]
            } on error {e} {
                return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
            }
        } else {
            return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        }
    }
    

    method isOnMap {geographicMapCellPosition} {
        set allBinaryTiledLayer [my getAllBinaryTiledLayer]
        set i_column [$geographicMapCellPosition getColumn]
        set i_row [$geographicMapCellPosition getRow]
        if {[expr {[expr {[$allBinaryTiledLayer getColumns] > $i_column}] && [expr {[$allBinaryTiledLayer getRows] > $i_row}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method getCellPositionAtNoThrow {x y x2 y2 geographicMapCellPositionList} {
        $geographicMapCellPositionList clear
        set allBinaryTiledLayer [my getAllBinaryTiledLayer]
        set i_columnMin [[my jget mathUtil] abs [expr {$x / [$allBinaryTiledLayer getCellHeight]}]]
        set i_rowMin [[my jget mathUtil] abs [expr {$y / [$allBinaryTiledLayer getCellWidth]}]]
        set i_columnMax [expr {[[my jget mathUtil] abs [expr {$x2 / [$allBinaryTiledLayer getCellHeight]}]] + 1}]
        set i_rowMax [expr {[[my jget mathUtil] abs [expr {$y2 / [$allBinaryTiledLayer getCellWidth]}]] + 1}]
        for {set columnIndex $i_columnMin} {[expr {$columnIndex < $i_columnMax}]} {jpostincr columnIndex 1} {
            for {set rowIndex $i_rowMin} {[expr {$rowIndex < $i_rowMax}]} {jpostincr rowIndex 1} {
                if {[expr {[expr {[$allBinaryTiledLayer getColumns] > $columnIndex}] && [expr {[$allBinaryTiledLayer getRows] > $rowIndex}]}]} {
                    $geographicMapCellPositionList add [[my jget geographicMapCellPositionFactory] getAt $columnIndex $rowIndex]
                }
            }
        }
        return $geographicMapCellPositionList
    }
    

    method getCellPositionsAt {layer currentCellPositionArray cellPositionArray} {
        set hasChanged false
        set size [$cellPositionArray length]
        set size2 [[$cellPositionArray get 0] length]
        set xPortion [expr {[$layer getXP] / ([jint [expr {$size - 1}]])}]
        set yPortion [expr {[$layer getYP] / ([jint [expr {$size - 1}]])}]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            for {set index2 0} {[expr {$index2 < $size2}]} {jpostincr index2 1} {
                set x [jint [expr {$xPortion * $index}]]
                set y [jint [expr {$yPortion * $index}]]
                [$cellPositionArray get $index] set $index2 [my getCellPositionAtXY $x $y]
                if {[expr {[[$currentCellPositionArray get $index] get $index2] != [[$cellPositionArray get $index] get $index2]}]} {
                    set hasChanged true
                }
            }
        }
        return $hasChanged
    }
    

    method getCellTypeAtXY {x y} {
        set cellPosition [my getCellPositionAtXY $x $y]
        return [my getCellTypeAt $cellPosition]
    }
    

    method getGeographicMapCellPositionFactory {} {
        return [my jget geographicMapCellPositionFactory]
    }
    

    method getGeographicMapCellPositionFactoryInterface {} {
        return [my jget geographicMapCellPositionFactoryInterface]
    }
    

    method getGeographicMapCellTypeFactory {} {
        return [my jget geographicMapCellTypeFactory]
    }
    

    method getId {} {
        return [next]
    }
    

    method getName {} {
        return [next]
    }
    

    method reset {} {
        next
    }
    

    method getAllBinaryTiledLayer {} {
        return [next]
    }
    

    method getCellTypeFromMapCellTypeInt {cellTypeId} {
        return [next $cellTypeId]
    }
    

    method getCellTypeAt {cellPosition} {
        return [next $cellPosition]
    }
    

    method getForegroundBasicColor {} {
        return [next]
    }
    

    method getBackgroundBasicColor {} {
        return [next]
    }
}

namespace eval ::BasicGeographicMap {
    variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue {}
    variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet 0
    proc staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY {} {
        variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue
        variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet
        if {!$NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet} {
            set NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet 1
            set NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue [jarray 0 {}]
        }
        return $NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue
    }
    proc staticSet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY {value} {
        variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue
        variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet
        set NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet 1
        set NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue $value
    }
}


