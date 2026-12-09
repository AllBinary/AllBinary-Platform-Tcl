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
# package org.allbinary.game.layer.geological.resources
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointLayer}

if {[info object isa class ::ResourceWaypointLayer]} {
    oo::define ::ResourceWaypointLayer superclass ::WaypointLayer
} else {
oo::class create ::ResourceWaypointLayer {
    superclass ::WaypointLayer
}
}

oo::define ::ResourceWaypointLayer {
    method initDefaults_ResourceWaypointLayer {} {
    }
    method initFields_ResourceWaypointLayer {} {
        return
    }
    
    constructor {remoteInfo parentLayer groupInterface rootName name animationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y} {
        my initDefaults_ResourceWaypointLayer
        next $remoteInfo $parentLayer $groupInterface $rootName $name $animationInterfaceFactoryInterface $proceduralAnimationInterfaceFactoryInterface $rectangle $x $y
        my initFields_ResourceWaypointLayer
    }
    

    method createHudPaintable {} {
        set rtsLayerHudPaintable [::GeologicalResourceInfoHudPaintableSingleton::getInstance]
        $rtsLayerHudPaintable setBasicColorP [[my jget allBinaryGameLayerManagerP] getForegroundBasicColor]
        $rtsLayerHudPaintable setRtsLayer [self]
        return $rtsLayerHudPaintable
    }
    

    method getHudPaintable {} {
        set rtsLayerHudPaintable [::GeologicalResourceInfoHudPaintableSingleton::getInstance]
        return $rtsLayerHudPaintable
    }
}
jregisterclass {org.allbinary.game.layer.geological.resources.ResourceWaypointLayer} ::ResourceWaypointLayer

namespace eval ::ResourceWaypointLayer {
}


