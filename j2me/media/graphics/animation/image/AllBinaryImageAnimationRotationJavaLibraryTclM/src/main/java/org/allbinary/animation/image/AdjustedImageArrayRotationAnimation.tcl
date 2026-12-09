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
# package org.allbinary.animation.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageArrayRotationAnimation}

#TWB - Adjustments should be done in the resource creation and not at the animation level
if {[info object isa class ::AdjustedImageArrayRotationAnimation]} {
    oo::define ::AdjustedImageArrayRotationAnimation superclass ::ImageArrayRotationAnimation
} else {
oo::class create ::AdjustedImageArrayRotationAnimation {
    superclass ::ImageArrayRotationAnimation
}
}

oo::define ::AdjustedImageArrayRotationAnimation {
    method initDefaults_AdjustedImageArrayRotationAnimation {} {
        my jset dx 0
        my jset dy 0
    }
    method initFields_AdjustedImageArrayRotationAnimation {} {
        
        
        return
    }
    
    
    
    constructor {imageArray angleInfo totalAngle dx dy animationBehavior} {
        my initDefaults_AdjustedImageArrayRotationAnimation
        next $imageArray $angleInfo $totalAngle $animationBehavior
        my initFields_AdjustedImageArrayRotationAnimation
        my init $dx $dy
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args dx dy
        my setDx $dx
        my setDy $dy
            return
        }
        return [next {*}$args]
    }
    

    method paintXY {graphics x y} {
        my [jsupermethod [self class] paintXY] $graphics [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
    }
    

    method setDx {dx} {
        my jset dx $dx
    }
    

    method getDx {} {
        return [my jget dx]
    }
    

    method setDy {dy} {
        my jset dy $dy
    }
    

    method getDy {} {
        return [my jget dy]
    }
}
jregisterclass {org.allbinary.animation.image.AdjustedImageArrayRotationAnimation} ::AdjustedImageArrayRotationAnimation

namespace eval ::AdjustedImageArrayRotationAnimation {
    proc createAdjustedImageArrayRotationAnimationInfo {anyType animationBehavior} {
        set imageRotationAnimationInfo $anyType
        return [::AdjustedImageArrayRotationAnimation new [$imageRotationAnimationInfo getImageArray] [$imageRotationAnimationInfo getAngleInfoP] [$imageRotationAnimationInfo getTotalAngle] [$imageRotationAnimationInfo getDx] [$imageRotationAnimationInfo getDy] $animationBehavior]
    }
    proc createAnimation {imageArray angleInfo totalAngle animationBehavior} {
        return [::AdjustedImageArrayRotationAnimation new $imageArray $angleInfo $totalAngle [expr {-[expr {[[$imageArray get 0] getWidth] >> 2}]}] [expr {-[expr {[[$imageArray get 0] getHeight] >> 2}]}] $animationBehavior]
    }
}


