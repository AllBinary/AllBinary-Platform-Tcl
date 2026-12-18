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
    method initDefaults_BasicGeographicMap {} {
        my variable mathUtil geographicMapCellPositionFactory geographicMapCellPositionFactoryInterface geographicMapCellTypeFactory
        set mathUtil {}
        set geographicMapCellPositionFactory {}
        set geographicMapCellPositionFactoryInterface {}
        set geographicMapCellTypeFactory {}
    }
    method initFields_BasicGeographicMap {} {
        my jset mathUtil [::MathUtil::getInstance]
        
        
        
        return
    }
    
    constructor {id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory} {
        my initDefaults_BasicGeographicMap
        next $id $name $cellTypeIdToGeographicMapCellType $tiledLayer $foregroundBasicColor $backgroundBasicColor
        my initFields_BasicGeographicMap
        my jset geographicMapCellPositionFactoryInterface $geographicMapCellPositionFactoryInterface
        my jset geographicMapCellPositionFactory [$geographicMapCellPositionBaseFactory getInstance [self]]
        my jset geographicMapCellTypeFactory $geographicMapCellTypeFactory
    }
    

    method getCellPosition {direction oldGeographicMapCellPosition} {
        my variable geographicMapCellPositionFactory
        set switchSelector $direction
        if {$switchSelector == 0} {
                return [$geographicMapCellPositionFactory getAt [jint [expr {[$oldGeographicMapCellPosition getColumn] - 1}]] [$oldGeographicMapCellPosition getRow]]
        } elseif {$switchSelector == 1} {
                return [$geographicMapCellPositionFactory getAt [jint [expr {[$oldGeographicMapCellPosition getColumn] + 1}]] [$oldGeographicMapCellPosition getRow]]
        } elseif {$switchSelector == 2} {
                return [$geographicMapCellPositionFactory getAt [$oldGeographicMapCellPosition getColumn] [jint [expr {[$oldGeographicMapCellPosition getRow] - 1}]]]
        } elseif {$switchSelector == 3} {
                return [$geographicMapCellPositionFactory getAt [$oldGeographicMapCellPosition getColumn] [jint [expr {[$oldGeographicMapCellPosition getRow] + 1}]]]
        } else {
                ::error [jexception Exception "Only Four Directions"]
        }
    }
    

    method getCellPositionNoThrow {direction oldGeographicMapCellPosition} {
        my variable geographicMapCellPositionFactory
        set switchSelector $direction
        if {$switchSelector == 0} {
                if {[expr {[jint [expr {[$oldGeographicMapCellPosition getColumn] - 1}]] >= 0}]} {
                    return [$geographicMapCellPositionFactory getAt [jint [expr {[$oldGeographicMapCellPosition getColumn] - 1}]] [$oldGeographicMapCellPosition getRow]]
                } else {
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                }
        } elseif {$switchSelector == 1} {
                if {[expr {[jint [expr {[$oldGeographicMapCellPosition getColumn] + 1}]] < [[my getAllBinaryTiledLayer] getColumns]}]} {
                    return [$geographicMapCellPositionFactory getAt [jint [expr {[$oldGeographicMapCellPosition getColumn] + 1}]] [$oldGeographicMapCellPosition getRow]]
                } else {
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                }
        } elseif {$switchSelector == 2} {
                if {[expr {[jint [expr {[$oldGeographicMapCellPosition getRow] - 1}]] >= 0}]} {
                    return [$geographicMapCellPositionFactory getAt [$oldGeographicMapCellPosition getColumn] [jint [expr {[$oldGeographicMapCellPosition getRow] - 1}]]]
                } else {
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                }
        } elseif {$switchSelector == 3} {
                if {[expr {[jint [expr {[$oldGeographicMapCellPosition getRow] + 1}]] < [[my getAllBinaryTiledLayer] getRows]}]} {
                    return [$geographicMapCellPositionFactory getAt [$oldGeographicMapCellPosition getColumn] [jint [expr {[$oldGeographicMapCellPosition getRow] + 1}]]]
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
        my variable mathUtil
        set allBinaryTiledLayer [my getAllBinaryTiledLayer]
        set i_column [$mathUtil abs [jdiv $x [$allBinaryTiledLayer getCellHeight]]]
        set i_row [$mathUtil abs [jdiv $y [$allBinaryTiledLayer getCellWidth]]]
        return [[my jget geographicMapCellPositionFactory] getAt $i_column $i_row]
    }
    

    method getCellPositionAtXYNoThrow {x y} {
        my variable mathUtil
        set allBinaryTiledLayer [my getAllBinaryTiledLayer]
        set i_column [$mathUtil abs [jdiv $x [$allBinaryTiledLayer getCellHeight]]]
        set i_row [$mathUtil abs [jdiv $y [$allBinaryTiledLayer getCellWidth]]]
        if {[expr {[expr {[$allBinaryTiledLayer getColumns] > $i_column}] && [expr {[$allBinaryTiledLayer getRows] > $i_row}]}]} {
            try {
                return [[my jget geographicMapCellPositionFactory] getAt $i_column $i_row]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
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
        my variable mathUtil
        $geographicMapCellPositionList clear
        set allBinaryTiledLayer [my getAllBinaryTiledLayer]
        set i_columnMin [$mathUtil abs [jdiv $x [$allBinaryTiledLayer getCellHeight]]]
        set i_rowMin [$mathUtil abs [jdiv $y [$allBinaryTiledLayer getCellWidth]]]
        set i_columnMax [jint [expr {[$mathUtil abs [jdiv $x2 [$allBinaryTiledLayer getCellHeight]]] + 1}]]
        set i_rowMax [jint [expr {[$mathUtil abs [jdiv $y2 [$allBinaryTiledLayer getCellWidth]]] + 1}]]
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
        set xPortion [jdiv [$layer getXP] [jint [expr {$size - 1}]]]
        set yPortion [jdiv [$layer getYP] [jint [expr {$size - 1}]]]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            for {set index2 0} {[expr {$index2 < $size2}]} {jpostincr index2 1} {
                set x [jint [expr {$xPortion * $index}]]
                set y [jint [expr {$yPortion * $index}]]
                {*}[$cellPositionArray rowCommand $index] set $index2 [my getCellPositionAtXY $x $y]
                if {[expr {[{*}[$currentCellPositionArray rowCommand $index] get $index2] != [{*}[$cellPositionArray rowCommand $index] get $index2]}]} {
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
        return [my [jsupermethod [self class] getId]]
    }
    

    method getName {} {
        return [my [jsupermethod [self class] getName]]
    }
    

    method reset {} {
        my [jsupermethod [self class] reset]
    }
    

    method getAllBinaryTiledLayer {} {
        return [my [jsupermethod [self class] getAllBinaryTiledLayer]]
    }
    

    method getCellTypeFromMapCellTypeInt {cellTypeId} {
        return [my [jsupermethod [self class] getCellTypeFromMapCellTypeInt] $cellTypeId]
    }
    

    method getCellTypeAt {cellPosition} {
        return [my [jsupermethod [self class] getCellTypeAt] $cellPosition]
    }
    

    method getForegroundBasicColor {} {
        return [my [jsupermethod [self class] getForegroundBasicColor]]
    }
    

    method getBackgroundBasicColor {} {
        return [my [jsupermethod [self class] getBackgroundBasicColor]]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.BasicGeographicMap} ::BasicGeographicMap {::GeographicMapInterface}

namespace eval ::BasicGeographicMap {
    variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue {}
    variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet 0
    proc staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY {} {
        variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue
        variable NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet
        if {!$NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet} {
            set NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet 1
            set NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue [jarray 0 {} {ClassOrInterfaceType}]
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


