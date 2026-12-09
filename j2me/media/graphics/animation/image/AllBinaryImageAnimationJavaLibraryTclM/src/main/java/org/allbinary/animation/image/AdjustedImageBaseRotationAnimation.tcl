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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageBaseRotationAnimation}

if {[info object isa class ::AdjustedImageBaseRotationAnimation]} {
    oo::define ::AdjustedImageBaseRotationAnimation superclass ::ImageBaseRotationAnimation
} else {
oo::class create ::AdjustedImageBaseRotationAnimation {
    superclass ::ImageBaseRotationAnimation
}
}

oo::define ::AdjustedImageBaseRotationAnimation {
    method initDefaults_AdjustedImageBaseRotationAnimation {} {
        my jset dx 0
        my jset dy 0
    }
    method initFields_AdjustedImageBaseRotationAnimation {} {
        
        
        return
    }
    
    constructor {image angleInfo totalAngle dx dy animationBehavior} {
        my initDefaults_AdjustedImageBaseRotationAnimation
        next $image $angleInfo $totalAngle $animationBehavior
        my initFields_AdjustedImageBaseRotationAnimation
        my init $dx $dy
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args dx dy
        my jset dx $dx
        my jset dy $dy
            return
        }
        return [next {*}$args]
    }
    

    method paintXY {graphics x y} {
        my [jsupermethod [self class] paintXY] $graphics [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
    }
}
jregisterclass {org.allbinary.animation.image.AdjustedImageBaseRotationAnimation} ::AdjustedImageBaseRotationAnimation

namespace eval ::AdjustedImageBaseRotationAnimation {
}


