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
    method initDefaults_RTSLayerCompositePaintable {} {
        my variable upgradeCost downGradeCost UPGRADE DOWNGRADE upgradableRTSLayerHudPaintable
        set upgradeCost {}
        set downGradeCost {}
        set UPGRADE {}
        set DOWNGRADE {}
        set upgradableRTSLayerHudPaintable {}
    }
    method initFields_RTSLayerCompositePaintable {} {
        my jset upgradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset downGradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset UPGRADE "Up: \$"
        my jset DOWNGRADE "Down: \$-"
        
        return
    }
    
    constructor {upgradableRTSLayerHudPaintable} {
        my initDefaults_RTSLayerCompositePaintable
        next
        my initFields_RTSLayerCompositePaintable
        my jset upgradableRTSLayerHudPaintable $upgradableRTSLayerHudPaintable
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args rtsLayer
        if {[$rtsLayer isUpgradeable]} {
            my setUpgradeCost [jstr [[[::StringMaker new] append [my jget UPGRADE]] appendint [jint [$rtsLayer getUpgradeCost]]]]
        } else {
            my setUpgradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        if {[$rtsLayer isDowngradeable]} {
            my setDownGradeCost [jstr [[[::StringMaker new] append [my jget DOWNGRADE]] appendint [$rtsLayer getDowngradeCost]]]
        } else {
            my setDownGradeCost [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable upgradableRTSLayerHudPaintable
        $graphics drawString [my getDownGradeCost] [$upgradableRTSLayerHudPaintable jget textX] [$upgradableRTSLayerHudPaintable jget costY1] 0
        $graphics drawString [my getUpgradeCost] [$upgradableRTSLayerHudPaintable jget textX] [$upgradableRTSLayerHudPaintable jget costY] 0
            return
        }
        return [next {*}$args]
    }
    

    method setUpgradeCost {upgradeCost} {
        my jset upgradeCost $upgradeCost
    }
    
    method getUpgradeCost {args} {
        if {[llength $args] == 0} {
        return [my jget upgradeCost]
            return
        }
        return [next {*}$args]
    }
    

    method setDownGradeCost {downGradeCost} {
        my jset downGradeCost $downGradeCost
    }
    

    method getDownGradeCost {} {
        return [my jget downGradeCost]
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayerCompositePaintable} ::RTSLayerCompositePaintable

namespace eval ::RTSLayerCompositePaintable {
}


