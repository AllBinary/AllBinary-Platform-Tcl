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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryJ2SEImageRotationAnimation}

if {[info object isa class ::AllBinaryAdjustedJ2SEImageRotationAnimation]} {
    oo::define ::AllBinaryAdjustedJ2SEImageRotationAnimation superclass ::AllBinaryJ2SEImageRotationAnimation
} else {
oo::class create ::AllBinaryAdjustedJ2SEImageRotationAnimation {
    superclass ::AllBinaryJ2SEImageRotationAnimation
}
}

oo::define ::AllBinaryAdjustedJ2SEImageRotationAnimation {
    method initDefaults_AllBinaryAdjustedJ2SEImageRotationAnimation {} {
        my variable dx dy
        set dx 0
        set dy 0
    }
    method initFields_AllBinaryAdjustedJ2SEImageRotationAnimation {} {
        
        
        return
    }
    
    constructor {originalImage image angleInfo totalAngle dx dy animationBehavior} {
        my initDefaults_AllBinaryAdjustedJ2SEImageRotationAnimation
        next $originalImage $image $angleInfo $totalAngle $animationBehavior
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
    

    method paintXY {graphics x y} {
        my [jsupermethod [self class] paintXY] $graphics [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryAdjustedJ2SEImageRotationAnimation} ::AllBinaryAdjustedJ2SEImageRotationAnimation

namespace eval ::AllBinaryAdjustedJ2SEImageRotationAnimation {
}


