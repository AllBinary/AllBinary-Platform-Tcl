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
    method initDefaults_UpgradableWideRTSLayerPaintable {} {
        my variable cost
        set cost {}
    }
    method initFields_UpgradableWideRTSLayerPaintable {} {
        my jset cost [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    
    constructor {upgradableRTSLayerHudPaintable} {
        my initDefaults_UpgradableWideRTSLayerPaintable
        next $upgradableRTSLayerHudPaintable
        my initFields_UpgradableWideRTSLayerPaintable
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args rtsLayer
        my [jsupermethod [self class] update] $rtsLayer
        my setCost [jstr [[[[::StringMaker new] append [my getUpgradeCost]] append [[::CommonSeps::getInstance] jget SPACE]] append [my getDownGradeCost]]]
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        $graphics drawString [my getCost] [[my jget upgradableRTSLayerHudPaintable] jget textX] [[my jget upgradableRTSLayerHudPaintable] jget costY] 0
            return
        }
        return [next {*}$args]
    }
    

    method setCost {cost} {
        my jset cost $cost
    }
    
    method getCost {args} {
        if {[llength $args] == 0} {
        return [my jget cost]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.UpgradableWideRTSLayerPaintable} ::UpgradableWideRTSLayerPaintable

namespace eval ::UpgradableWideRTSLayerPaintable {
}


