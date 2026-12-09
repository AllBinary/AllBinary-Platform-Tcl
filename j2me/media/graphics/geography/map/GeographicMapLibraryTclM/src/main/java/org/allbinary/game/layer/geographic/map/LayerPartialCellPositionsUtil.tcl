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
# package org.allbinary.game.layer.geographic.map

if {[info object isa class ::LayerPartialCellPositionsUtil]} {
    oo::define ::LayerPartialCellPositionsUtil superclass ::JObject
} else {
oo::class create ::LayerPartialCellPositionsUtil {
    superclass ::JObject
}
}

oo::define ::LayerPartialCellPositionsUtil {
    method initDefaults_LayerPartialCellPositionsUtil {} {
    }
    method initFields_LayerPartialCellPositionsUtil {} {
        return
    }

    constructor {} {
        my initDefaults_LayerPartialCellPositionsUtil
        next
        my initFields_LayerPartialCellPositionsUtil
    }
    

    method getAll {geographicMapInterface layerInterface reusableList} {
        $reusableList clear
        set topLeftGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [$layerInterface getXP] [$layerInterface getYP]]
        set topRightGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [jint [expr {[$layerInterface getXP] + [$layerInterface getWidth]}]] [$layerInterface getYP]]
        set bottomLeftGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [$layerInterface getXP] [jint [expr {[$layerInterface getYP] + [$layerInterface getHeight]}]]]
        set bottomRightGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [jint [expr {[$layerInterface getXP] + [$layerInterface getWidth]}]] [jint [expr {[$layerInterface getYP] + [$layerInterface getHeight]}]]]
        if {[expr {$topLeftGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            $reusableList add $topLeftGeographicMapCellPosition
        }
        if {[expr {[expr {$topRightGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {$topLeftGeographicMapCellPosition ne $topRightGeographicMapCellPosition}]}]} {
            $reusableList add $topRightGeographicMapCellPosition
        }
        if {[expr {[expr {$bottomLeftGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {![$reusableList contains $bottomLeftGeographicMapCellPosition]}]}]} {
            $reusableList add $bottomLeftGeographicMapCellPosition
        }
        if {[expr {[expr {$bottomRightGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {![$reusableList contains $bottomRightGeographicMapCellPosition]}]}]} {
            $reusableList add $bottomRightGeographicMapCellPosition
        }
        return $reusableList
    }
    

    method getAllDXY {geographicMapInterface layerInterface dx dy reusableList} {
        $reusableList clear
        set topLeftGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [jint [expr {[$layerInterface getXP] + $dx}]] [jint [expr {[$layerInterface getYP] + $dy}]]]
        set topRightGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [jint [expr {[jint [expr {[$layerInterface getXP] + [$layerInterface getWidth]}]] + $dx}]] [jint [expr {[$layerInterface getYP] + $dy}]]]
        set bottomLeftGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [jint [expr {[$layerInterface getXP] + $dx}]] [jint [expr {[jint [expr {[$layerInterface getYP] + [$layerInterface getHeight]}]] + $dy}]]]
        set bottomRightGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow [jint [expr {[jint [expr {[$layerInterface getXP] + [$layerInterface getWidth]}]] + $dx}]] [jint [expr {[jint [expr {[$layerInterface getYP] + [$layerInterface getHeight]}]] + $dy}]]]
        if {[expr {$topLeftGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            $reusableList add $topLeftGeographicMapCellPosition
        }
        if {[expr {[expr {$topRightGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {$topLeftGeographicMapCellPosition ne $topRightGeographicMapCellPosition}]}]} {
            $reusableList add $topRightGeographicMapCellPosition
        }
        if {[expr {[expr {$bottomLeftGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {![$reusableList contains $bottomLeftGeographicMapCellPosition]}]}]} {
            $reusableList add $bottomLeftGeographicMapCellPosition
        }
        if {[expr {[expr {$bottomRightGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {![$reusableList contains $bottomRightGeographicMapCellPosition]}]}]} {
            $reusableList add $bottomRightGeographicMapCellPosition
        }
        return $reusableList
    }
    
}
jregisterclass {org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil} ::LayerPartialCellPositionsUtil

namespace eval ::LayerPartialCellPositionsUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LayerPartialCellPositionsUtil new]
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
        return [::LayerPartialCellPositionsUtil::staticGet_instance]
    }
}


