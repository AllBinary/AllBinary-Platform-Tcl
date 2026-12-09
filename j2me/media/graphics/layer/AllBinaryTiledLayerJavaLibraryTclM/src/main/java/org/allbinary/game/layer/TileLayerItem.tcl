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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ABCustomItem}

if {[info object isa class ::TileLayerItem]} {
    oo::define ::TileLayerItem superclass ::ABCustomItem
} else {
oo::class create ::TileLayerItem {
    superclass ::ABCustomItem
}
}

oo::define ::TileLayerItem {
    method initDefaults_TileLayerItem {} {
        my jset tiledLayer {}
    }
    method initFields_TileLayerItem {} {
        
        return
    }
    
    constructor {label tiledLayer layout altText backgroundBasicColor foregroundBasicColor} {
        my initDefaults_TileLayerItem
        next $label $backgroundBasicColor $foregroundBasicColor
        my initFields_TileLayerItem
        my jset tiledLayer $tiledLayer
    }
    

    method setOwner {owner} {
    }
    

    method getMinimumWidth {} {
        return [[my jget tiledLayer] getWidth]
    }
    

    method getMinimumHeight {} {
        return [[my jget tiledLayer] getHeight]
    }
    

    method getMinContentHeight {} {
        return [[my jget tiledLayer] getHeight]
    }
    

    method getMinContentWidth {} {
        return [[my jget tiledLayer] getWidth]
    }
    

    method getPrefContentHeight {width} {
        return [[my jget tiledLayer] getHeight]
    }
    

    method getPrefContentWidth {height} {
        return [[my jget tiledLayer] getWidth]
    }
    

    method paintXY {graphics x y} {
        [my jget tiledLayer] setPosition $x $y [[my jget tiledLayer] getZP]
        [my jget tiledLayer] paint $graphics
    }
    

    method paintUnselected {graphics x y} {
    }
    

    method getLabel {} {
        return [my [jsupermethod [self class] getLabel]]
    }
}
jregisterclass {org.allbinary.game.layer.TileLayerItem} ::TileLayerItem {::ABCustomItemInterface}

namespace eval ::TileLayerItem {
}


