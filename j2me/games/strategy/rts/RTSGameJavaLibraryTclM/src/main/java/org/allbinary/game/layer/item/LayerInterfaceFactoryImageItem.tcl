# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ABCustomImageItem}

if {[info object isa class ::LayerInterfaceFactoryImageItem]} {
    oo::define ::LayerInterfaceFactoryImageItem superclass ::ABCustomImageItem
} else {
oo::class create ::LayerInterfaceFactoryImageItem {
    superclass ::ABCustomImageItem
}
}

oo::define ::LayerInterfaceFactoryImageItem {
    method initDefaults_LayerInterfaceFactoryImageItem {} {
        my variable animationArray layerInterfaceFactoryInterface
        set animationArray {}
        set layerInterfaceFactoryInterface {}
    }
    method initFields_LayerInterfaceFactoryImageItem {} {
        
        
        return
    }
    
    constructor {label img layout altText basicColor animationArray layerInterfaceFactoryInterface} {
        my initDefaults_LayerInterfaceFactoryImageItem
        next $label $img $layout $altText $basicColor 0
        my jset animationArray $animationArray
        my jset layerInterfaceFactoryInterface $layerInterfaceFactoryInterface
    }
    

    method getLayerInterfaceFactoryInterface {} {
        return [my jget layerInterfaceFactoryInterface]
    }
    

    method paintXY {graphics x y} {
        my variable animationArray
        my [jsupermethod [self class] paintXY] $graphics $x $y
        for {set index [$animationArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationArray get $index] paintXY $graphics $x $y
        }
    }
}
jregisterclass {org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem} ::LayerInterfaceFactoryImageItem

namespace eval ::LayerInterfaceFactoryImageItem {
}


