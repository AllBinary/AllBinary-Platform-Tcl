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

if {[info object isa class ::LayerCoveringCellPositionsUtil]} {
    oo::define ::LayerCoveringCellPositionsUtil superclass ::JObject
} else {
oo::class create ::LayerCoveringCellPositionsUtil {
    superclass ::JObject
}
}

oo::define ::LayerCoveringCellPositionsUtil {
    method initDefaults_LayerCoveringCellPositionsUtil {} {
        my variable cellPositionsUtil
        set cellPositionsUtil {}
    }
    method initFields_LayerCoveringCellPositionsUtil {} {
        my jset cellPositionsUtil [::CellPositionsUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_LayerCoveringCellPositionsUtil
        next
        my initFields_LayerCoveringCellPositionsUtil
    }
    
    

    method getAllXY {geographicMapInterface layerInterface x y reusableList} {
        set topLeftGeographicMapCellPosition [$geographicMapInterface getCellPositionAtXY $x $y]
        return [my getAll $geographicMapInterface $topLeftGeographicMapCellPosition $layerInterface $reusableList]
    }
    

    method getAll {geographicMapInterface topLeftGeographicMapCellPosition layerInterface reusableList} {
        $reusableList clear
        set columns [jdiv [$layerInterface getWidth] [[$geographicMapInterface getAllBinaryTiledLayer] getCellWidth]]
        set rows [jdiv [$layerInterface getHeight] [[$geographicMapInterface getAllBinaryTiledLayer] getCellHeight]]
        if {[expr {$columns == 0}]} {
            set columns 1
        }
        if {[expr {$rows == 0}]} {
            set rows 1
        }
        return [[my jget cellPositionsUtil] getAll $geographicMapInterface $topLeftGeographicMapCellPosition $columns $rows $reusableList]
    }
}
jregisterclass {org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil} ::LayerCoveringCellPositionsUtil

namespace eval ::LayerCoveringCellPositionsUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LayerCoveringCellPositionsUtil new]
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
        return [::LayerCoveringCellPositionsUtil::staticGet_instance]
    }
}


