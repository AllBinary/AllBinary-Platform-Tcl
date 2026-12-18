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
    method initDefaults_TileLayerPositionIntoViewPosition {} {
        my variable tiledLayer
        set tiledLayer {}
    }
    method initFields_TileLayerPositionIntoViewPosition {} {
        my jset tiledLayer [::NullLayer::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_TileLayerPositionIntoViewPosition
        next 0 0 0
        my initFields_TileLayerPositionIntoViewPosition
    }
    

    method getX {} {
        return [expr {[my [jsupermethod [self class] getX]] - [[my jget tiledLayer] getXP]}]
    }
    

    method getY {} {
        return [expr {[my [jsupermethod [self class] getY]] - [[my jget tiledLayer] getYP]}]
    }
    

    method getZ {} {
        return [expr {[my [jsupermethod [self class] getZ]] - [[my jget tiledLayer] getZP]}]
    }
    

    method setTiledLayer {tiledLayer} {
        my jset tiledLayer $tiledLayer
    }
}
jregisterclass {org.allbinary.game.view.TileLayerPositionIntoViewPosition} ::TileLayerPositionIntoViewPosition

namespace eval ::TileLayerPositionIntoViewPosition {
}


