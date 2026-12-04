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
# package org.allbinary.game.layer.waypoint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SelectionHudPaintable}

if {[info object isa class ::WaypointInfoHudPaintable]} {
    oo::define ::WaypointInfoHudPaintable superclass ::SelectionHudPaintable
} else {
oo::class create ::WaypointInfoHudPaintable {
    superclass ::SelectionHudPaintable
}
}

oo::define ::WaypointInfoHudPaintable {
    method initFields_WaypointInfoHudPaintable {} {
        my jset keyvalueDrawString {}
        my jset rtsLayerP {}
        my jset textLine2Y 0
        
        my jset rtsLayerP [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        my jset textLine2Y 0
        return
    }
    

    constructor {} {
        next
        my initFields_WaypointInfoHudPaintable
        my jset keyvalueDrawString [::KeyValueDrawString new "Owner: " [my jget textX]]
    }
    

    method updateMeasurement {graphics} {
        next $graphics
        set font [$graphics getFont]
        my jset textLine2Y ([expr {[my jget y] + [$font getHeight]}])
    }
    

    method updateSelectionInfo {} {
        set rtsLayer [my jget rtsLayerP]
        my setName [$rtsLayer getName]
        my setAnimationInterface [$rtsLayer getVerticleBuildAnimationInterface]
        [my jget keyvalueDrawString] update [[$rtsLayer getParentLayer] getName]
    }
    

    method setRtsLayer {rtsLayer} {
        my jset rtsLayerP $rtsLayer
    }
    

    method getRtsLayer {} {
        return [my jget rtsLayerP]
    }
    

    method paint {graphics} {
        next $graphics
        [my jget keyvalueDrawString] paint $graphics [my jget textLine2Y]
        [my getAnimationInterface] paintXY $graphics [my jget imageX] [my jget y]
    }
}

namespace eval ::WaypointInfoHudPaintable {
}


