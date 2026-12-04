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

if {[info object isa class ::TileLayerPositionIntoViewPosition]} {
    oo::define ::TileLayerPositionIntoViewPosition superclass ::ViewPosition
} else {
oo::class create ::TileLayerPositionIntoViewPosition {
    superclass ::ViewPosition
}
}

oo::define ::TileLayerPositionIntoViewPosition {
    method initFields_TileLayerPositionIntoViewPosition {} {
        my jset tiledLayer {}
        my jset tiledLayer [::NullLayer::getInstance]
        return
    }
    

    constructor {} {
        next 0 0 0
        my initFields_TileLayerPositionIntoViewPosition
    }
    

    method getX {} {
        return [expr {[next] - [[my jget tiledLayer] getXP]}]
    }
    

    method getY {} {
        return [expr {[next] - [[my jget tiledLayer] getYP]}]
    }
    

    method getZ {} {
        return [expr {[next] - [[my jget tiledLayer] getZP]}]
    }
    

    method setTiledLayer {tiledLayer} {
        my jset tiledLayer $tiledLayer
    }
}

namespace eval ::TileLayerPositionIntoViewPosition {
}


