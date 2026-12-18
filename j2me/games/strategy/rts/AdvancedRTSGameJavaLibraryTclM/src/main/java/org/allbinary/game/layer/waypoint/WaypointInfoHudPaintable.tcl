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
    method initDefaults_WaypointInfoHudPaintable {} {
        my variable keyvalueDrawString rtsLayerP textLine2Y
        set keyvalueDrawString {}
        set rtsLayerP {}
        set textLine2Y 0
    }
    method initFields_WaypointInfoHudPaintable {} {
        
        my jset rtsLayerP [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        
        return
    }
    
    constructor {} {
        my initDefaults_WaypointInfoHudPaintable
        next
        my initFields_WaypointInfoHudPaintable
        my jset keyvalueDrawString [::KeyValueDrawString new "Owner: " [my jget textX]]
    }
    

    method updateMeasurement {graphics} {
        my [jsupermethod [self class] updateMeasurement] $graphics
        set font [$graphics getFont]
        my jset textLine2Y [expr {[my jget y] + [$font getHeight]}]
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
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my [jsupermethod [self class] paint] $graphics
        [my jget keyvalueDrawString] paint $graphics [my jget textLine2Y]
        [my getAnimationInterface] paintXY $graphics [my jget imageX] [my jget y]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable} ::WaypointInfoHudPaintable

namespace eval ::WaypointInfoHudPaintable {
}


