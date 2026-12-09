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
# package org.allbinary.game.view
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ViewPosition}

if {[info object isa class ::StaticTileLayerIntoPositionViewPosition]} {
    oo::define ::StaticTileLayerIntoPositionViewPosition superclass ::ViewPosition
} else {
oo::class create ::StaticTileLayerIntoPositionViewPosition {
    superclass ::ViewPosition
}
}

oo::define ::StaticTileLayerIntoPositionViewPosition {
    method initDefaults_StaticTileLayerIntoPositionViewPosition {} {
    }
    method initFields_StaticTileLayerIntoPositionViewPosition {} {
        return
    }
    
    constructor {} {
        my initDefaults_StaticTileLayerIntoPositionViewPosition
        next 0 0 0
        my initFields_StaticTileLayerIntoPositionViewPosition
    }
    

    method getX {} {
        return [expr {[my [jsupermethod [self class] getX]] - [[::StaticTileLayerIntoPositionViewPosition::staticGet_tiledLayer] getXP]}]
    }
    

    method getY {} {
        return [expr {[my [jsupermethod [self class] getY]] - [[::StaticTileLayerIntoPositionViewPosition::staticGet_tiledLayer] getYP]}]
    }
    

    method getZ {} {
        return [expr {[my [jsupermethod [self class] getZ]] - [[::StaticTileLayerIntoPositionViewPosition::staticGet_tiledLayer] getZP]}]
    }
    
}
jregisterclass {org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition} ::StaticTileLayerIntoPositionViewPosition

namespace eval ::StaticTileLayerIntoPositionViewPosition {
    variable tiledLayerValue {}
    variable tiledLayerSet 0
    proc staticGet_tiledLayer {} {
        variable tiledLayerValue
        variable tiledLayerSet
        if {!$tiledLayerSet} {
            set tiledLayerSet 1
            set tiledLayerValue [::NullLayer::getInstance]
        }
        return $tiledLayerValue
    }
    proc staticSet_tiledLayer {value} {
        variable tiledLayerValue
        variable tiledLayerSet
        set tiledLayerSet 1
        set tiledLayerValue $value
    }
    variable layerValue {}
    variable layerSet 0
    proc staticGet_layer {} {
        variable layerValue
        variable layerSet
        if {!$layerSet} {
            set layerSet 1
            set layerValue [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        }
        return $layerValue
    }
    proc staticSet_layer {value} {
        variable layerValue
        variable layerSet
        set layerSet 1
        set layerValue $value
    }
    proc setTiledLayer {tiledLayer} {
        ::StaticTileLayerIntoPositionViewPosition::staticSet_tiledLayer $tiledLayer
    }
}


