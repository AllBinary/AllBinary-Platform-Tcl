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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::RTSLayerTextAnimation]} {
    oo::define ::RTSLayerTextAnimation superclass ::Animation
} else {
oo::class create ::RTSLayerTextAnimation {
    superclass ::Animation
}
}

oo::define ::RTSLayerTextAnimation {
    method initDefaults_RTSLayerTextAnimation {} {
        my variable image text myFontProcessor fontHeight
        set image {}
        set text {}
        set myFontProcessor {}
        set fontHeight 0
    }
    method initFields_RTSLayerTextAnimation {} {
        
        
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset fontHeight 0
        return
    }
    
    constructor {text image} {
        my initDefaults_RTSLayerTextAnimation
        next
        my initFields_RTSLayerTextAnimation
        my jset text $text
        my jset image $image
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset fontHeight [$font getHeight]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method paintXY {graphics x y} {
        [my jget myFontProcessor] process $graphics
        my [jsupermethod [self class] paintXY] $graphics $x $y
        set adjustedCostY [jint [expr {[[my jget image] getHeight] - [my jget fontHeight]}]]
        $graphics drawString [my jget text] $x [jint [expr {$y + $adjustedCostY}]] 0
    }
}
jregisterclass {org.allbinary.game.layer.item.RTSLayerTextAnimation} ::RTSLayerTextAnimation {::UpdateMyFontInterface}

namespace eval ::RTSLayerTextAnimation {
}


