#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.animation.vector
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CircleAnimation}

if {[info object isa class ::AdjustedCircleAnimation]} {
    oo::define ::AdjustedCircleAnimation superclass ::CircleAnimation
} else {
oo::class create ::AdjustedCircleAnimation {
    superclass ::CircleAnimation
}
}

oo::define ::AdjustedCircleAnimation {
    method initDefaults_AdjustedCircleAnimation {} {
        my variable xAdjustment yAdjustment
        set xAdjustment 0
        set yAdjustment 0
    }
    method initFields_AdjustedCircleAnimation {} {
        
        
        return
    }
    
    
    
    constructor {width height basicColor} {
        my initDefaults_AdjustedCircleAnimation
        next $width $height $basicColor
    }
    

    method initXY {xAdjustment yAdjustment} {
        my jset xAdjustment $xAdjustment
        my jset yAdjustment $yAdjustment
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args innerWidth
        my variable xAdjustment yAdjustment
        if {[::AndroidUtil::isAndroid]} {
            set widthPortion [jdiv [jint [expr {[jdiv $innerWidth 3] * 10}]] 7]
            my jset xAdjustment [expr {-[expr {[expr {[my jget width] >> 1}] - $widthPortion}]}]
            my jset yAdjustment $xAdjustment
        } else {
            my jset xAdjustment [expr {-[expr {[expr {[my jget width] >> 1}] - $innerWidth}]}]
            my jset yAdjustment $xAdjustment
        }
            return
        }
        return [next {*}$args]
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        $graphics drawArc [jint [expr {$x + [my jget xAdjustment]}]] [jint [expr {$y + [my jget yAdjustment]}]] [my jget width] [my jget height] 0 [my jget TOTAL_ANGLE]
    }
}
jregisterclass {org.allbinary.animation.vector.AdjustedCircleAnimation} ::AdjustedCircleAnimation

namespace eval ::AdjustedCircleAnimation {
    proc createAnimation {width height xAdjustment yAdjustment basicColor} {
        set adjustedCircleAnimation [::AdjustedCircleAnimation new $width $height $basicColor]
        $adjustedCircleAnimation initXY $xAdjustment $yAdjustment
        return $adjustedCircleAnimation
    }
    proc createW {width height innerWidth basicColor} {
        set adjustedCircleAnimation [::AdjustedCircleAnimation new $width $height $basicColor]
        $adjustedCircleAnimation init $innerWidth
        return $adjustedCircleAnimation
    }
}


