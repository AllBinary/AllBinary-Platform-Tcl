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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::RTSLayerCompositePaintable]} {
    oo::define ::RTSLayerCompositePaintable superclass ::Paintable
} else {
oo::class create ::RTSLayerCompositePaintable {
    superclass ::Paintable
}
}

oo::define ::RTSLayerCompositePaintable {
    method initFields_RTSLayerCompositePaintable {} {
        my jset upgradeCost {}
        my jset downGradeCost {}
        my jset UPGRADE {}
        my jset DOWNGRADE {}
        my jset upgradableRTSLayerHudPaintable {}
        my jset upgradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset downGradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset UPGRADE "Up: \$"
        my jset DOWNGRADE "Down: \$-"
        
        return
    }
    

    constructor {upgradableRTSLayerHudPaintable} {
        next
        my initFields_RTSLayerCompositePaintable
        my jset upgradableRTSLayerHudPaintable $upgradableRTSLayerHudPaintable
    }
    

    method update {rtsLayer} {
        if {[$rtsLayer isUpgradeable]} {
            my setUpgradeCost [[[[::StringMaker new] append [my jget UPGRADE]] appendint [jint [$rtsLayer getUpgradeCost]]] toString]
        } else {
            my setUpgradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        if {[$rtsLayer isDowngradeable]} {
            my setDownGradeCost [[[[::StringMaker new] append [my jget DOWNGRADE]] appendint [jint [$rtsLayer getDowngradeCost]]] toString]
        } else {
            my setDownGradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
    }
    

    method paint {graphics} {
        $graphics drawString [my getDownGradeCost] [[my jget upgradableRTSLayerHudPaintable] jget textX] [[my jget upgradableRTSLayerHudPaintable] jget costY1] 0
        $graphics drawString [my getUpgradeCost] [[my jget upgradableRTSLayerHudPaintable] jget textX] [[my jget upgradableRTSLayerHudPaintable] jget costY] 0
    }
    

    method setUpgradeCost {upgradeCost} {
        my jset upgradeCost $upgradeCost
    }
    

    method getUpgradeCost {} {
        return [my jget upgradeCost]
    }
    

    method setDownGradeCost {downGradeCost} {
        my jset downGradeCost $downGradeCost
    }
    

    method getDownGradeCost {} {
        return [my jget downGradeCost]
    }
}

namespace eval ::RTSLayerCompositePaintable {
}


