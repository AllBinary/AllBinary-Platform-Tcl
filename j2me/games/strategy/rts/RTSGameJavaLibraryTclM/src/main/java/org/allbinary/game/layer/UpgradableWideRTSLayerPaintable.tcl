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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSLayerCompositePaintable}

if {[info object isa class ::UpgradableWideRTSLayerPaintable]} {
    oo::define ::UpgradableWideRTSLayerPaintable superclass ::RTSLayerCompositePaintable
} else {
oo::class create ::UpgradableWideRTSLayerPaintable {
    superclass ::RTSLayerCompositePaintable
}
}

oo::define ::UpgradableWideRTSLayerPaintable {
    method initFields_UpgradableWideRTSLayerPaintable {} {
        my jset cost {}
        my jset cost [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    

    constructor {upgradableRTSLayerHudPaintable} {
        next $upgradableRTSLayerHudPaintable
        my initFields_UpgradableWideRTSLayerPaintable
    }
    

    method update {rtsLayer} {
        next $rtsLayer
        my setCost [[[[[::StringMaker new] append [my getUpgradeCost]] append [[::CommonSeps::getInstance] jget SPACE]] append [my getDownGradeCost]] toString]
    }
    

    method paint {graphics} {
        $graphics drawString [my getCost] [[my jget upgradableRTSLayerHudPaintable] jget textX] [[my jget upgradableRTSLayerHudPaintable] jget costY] 0
    }
    

    method setCost {cost} {
        my jset cost $cost
    }
    

    method getCost {} {
        return [my jget cost]
    }
}

namespace eval ::UpgradableWideRTSLayerPaintable {
}


