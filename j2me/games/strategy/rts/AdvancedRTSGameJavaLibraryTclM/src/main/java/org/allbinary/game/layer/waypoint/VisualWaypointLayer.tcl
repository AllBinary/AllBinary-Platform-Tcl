# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointLayer}

if {[info object isa class ::VisualWaypointLayer]} {
    oo::define ::VisualWaypointLayer superclass ::WaypointLayer
} else {
oo::class create ::VisualWaypointLayer {
    superclass ::WaypointLayer
}
}

oo::define ::VisualWaypointLayer {
    method initDefaults_VisualWaypointLayer {} {
    }
    method initFields_VisualWaypointLayer {} {
        return
    }
    
    constructor {remoteInfo parentLayer groupInterface rootName name animationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y} {
        my initDefaults_VisualWaypointLayer
        next $remoteInfo $parentLayer $groupInterface $rootName $name $animationInterfaceFactoryInterface $proceduralAnimationInterfaceFactoryInterface $rectangle $x $y
        my initFields_VisualWaypointLayer
    }
    

    method createHudPaintable {} {
        set rtsLayerHudPaintable [::WaypointInfoHudPaintableSingleton::getInstance]
        $rtsLayerHudPaintable setBasicColorP [[my jget allBinaryGameLayerManagerP] getForegroundBasicColor]
        $rtsLayerHudPaintable setRtsLayer [self]
        return $rtsLayerHudPaintable
    }
    

    method getHudPaintable {} {
        set rtsLayerHudPaintable [::WaypointInfoHudPaintableSingleton::getInstance]
        return $rtsLayerHudPaintable
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.VisualWaypointLayer} ::VisualWaypointLayer

namespace eval ::VisualWaypointLayer {
}


