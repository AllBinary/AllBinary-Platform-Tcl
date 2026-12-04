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
    method initFields_LayerInterfaceFactoryImageItem {} {
        my jset animationArray {}
        my jset layerInterfaceFactoryInterface {}
        
        
        return
    }
    

    constructor {label img layout altText basicColor animationArray layerInterfaceFactoryInterface} {
        next $label $img $layout $altText $basicColor 0
        my initFields_LayerInterfaceFactoryImageItem
        my jset animationArray $animationArray
        my jset layerInterfaceFactoryInterface $layerInterfaceFactoryInterface
    }
    

    method getLayerInterfaceFactoryInterface {} {
        return [my jget layerInterfaceFactoryInterface]
    }
    

    method paintXY {graphics x y} {
        next $graphics $x $y
        for {set index [[my jget animationArray] length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [[my jget animationArray] get $index] paintXY $graphics $x $y
        }
    }
}

namespace eval ::LayerInterfaceFactoryImageItem {
}


