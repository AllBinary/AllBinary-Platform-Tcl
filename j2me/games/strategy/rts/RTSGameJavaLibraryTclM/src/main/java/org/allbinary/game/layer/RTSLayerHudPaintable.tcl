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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SelectionHudPaintable}

if {[info object isa class ::RTSLayerHudPaintable]} {
    oo::define ::RTSLayerHudPaintable superclass ::SelectionHudPaintable
} else {
oo::class create ::RTSLayerHudPaintable {
    superclass ::SelectionHudPaintable
}
}

oo::define ::RTSLayerHudPaintable {
    method initDefaults_RTSLayerHudPaintable {} {
        my variable weaponProperties rtsLayer costY costY1 fontHeight
        set weaponProperties {}
        set rtsLayer {}
        set costY 0
        set costY1 0
        set fontHeight 0
    }
    method initFields_RTSLayerHudPaintable {} {
        my jset weaponProperties [[::StringUtil::getInstance] getArrayInstance]
        my jset rtsLayer [::CollidableDestroyableDamageableLayer::getNullInstance]
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_RTSLayerHudPaintable
        next
        my initFields_RTSLayerHudPaintable
    }
    

    method updateMeasurement {graphics} {
        my variable weaponProperties costY costY1 fontHeight
        my [jsupermethod [self class] updateMeasurement] $graphics
        set font [$graphics getFont]
        my jset fontHeight [$font getHeight]
        my jset costY1 [expr {[my jget y] + [jint [expr {[jint [expr {[$weaponProperties length] + 1}]] * $fontHeight}]]}]
        if {[expr {![::AndroidUtil::isAndroid]}]} {
            my jset costY $costY1
        } else {
            my jset costY [expr {[my jget y] + [jint [expr {[jint [expr {[$weaponProperties length] + 2}]] * $fontHeight}]]}]
        }
    }
    

    method updateSelectionInfo {} {
        my setName [[my getRtsLayer] getName]
        set partInterface [[[my getRtsLayer] getPartInterfaceArray] get 0]
        my jset weaponProperties [[$partInterface getWeaponProperties] toStringArray]
        my jset myFontProcessor [my jget updateMyFontProcessor]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable weaponProperties
        my [jsupermethod [self class] paint] $graphics
        set size [$weaponProperties length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $graphics drawString [$weaponProperties get $index] [my jget textX] [expr {[my jget y] + [jint [expr {[jint [expr {$index + 1}]] * [my jget fontHeight]}]]}] 0
        }
            return
        }
        return [next {*}$args]
    }
    

    method setRtsLayer {rtsLayer} {
        my jset rtsLayer $rtsLayer
    }
    

    method getRtsLayer {} {
        return [my jget rtsLayer]
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayerHudPaintable} ::RTSLayerHudPaintable {::UpdateMyFontInterface}

namespace eval ::RTSLayerHudPaintable {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::RTSLayerHudPaintable new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::RTSLayerHudPaintable::staticGet_instance]
    }
}


