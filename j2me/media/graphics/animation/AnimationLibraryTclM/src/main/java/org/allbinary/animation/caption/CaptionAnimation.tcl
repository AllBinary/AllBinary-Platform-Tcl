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
# package org.allbinary.animation.caption
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::CaptionAnimation]} {
    oo::define ::CaptionAnimation superclass ::Animation
} else {
oo::class create ::CaptionAnimation {
    superclass ::Animation
}
}

oo::define ::CaptionAnimation {
    method initDefaults_CaptionAnimation {} {
        my variable animationInterface overlayAnimationInterface captionDx captionDy dx dy
        set animationInterface {}
        set overlayAnimationInterface {}
        set captionDx 0
        set captionDy 0
        set dx 0
        set dy 0
    }
    method initFields_CaptionAnimation {} {
        
        
        
        
        
        
        return
    }
    
    constructor {animationInterface overlayAnimationInterface captionDx captionDy dx dy} {
        my initDefaults_CaptionAnimation
        next
        my jset animationInterface $animationInterface
        my jset overlayAnimationInterface $overlayAnimationInterface
        my jset captionDx $captionDx
        my jset captionDy $captionDy
        my jset dx $dx
        my jset dy $dy
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        my variable captionDx captionDy
        [my jget animationInterface] paintXY $graphics [jint [expr {$x + $captionDx}]] [jint [expr {$y + $captionDy}]]
        [my jget overlayAnimationInterface] paintXY $graphics [jint [expr {[jint [expr {$x + $captionDx}]] + [my jget dx]}]] [jint [expr {[jint [expr {$y + $captionDy}]] + [my jget dy]}]]
    }
    

    method paintThreedXYZ {graphics x y z} {
        my variable captionDx captionDy
        [my jget animationInterface] paintThreedXYZ $graphics [jint [expr {$x + $captionDx}]] [jint [expr {$y + $captionDy}]] $z
        [my jget overlayAnimationInterface] paintThreedXYZ $graphics [jint [expr {[jint [expr {$x + $captionDx}]] + [my jget dx]}]] [jint [expr {[jint [expr {$y + $captionDy}]] + [my jget dy]}]] $z
    }
}
jregisterclass {org.allbinary.animation.caption.CaptionAnimation} ::CaptionAnimation

namespace eval ::CaptionAnimation {
}


