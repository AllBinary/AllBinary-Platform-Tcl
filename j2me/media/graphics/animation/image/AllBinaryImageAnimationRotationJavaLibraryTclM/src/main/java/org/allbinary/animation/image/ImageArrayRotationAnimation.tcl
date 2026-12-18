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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageArrayBaseRotationAnimation}

if {[info object isa class ::ImageArrayRotationAnimation]} {
    oo::define ::ImageArrayRotationAnimation superclass ::ImageArrayBaseRotationAnimation
} else {
oo::class create ::ImageArrayRotationAnimation {
    superclass ::ImageArrayBaseRotationAnimation
}
}

oo::define ::ImageArrayRotationAnimation {
    method initDefaults_ImageArrayRotationAnimation {} {
        my variable expectedTotalFrames
        set expectedTotalFrames 0
    }
    method initFields_ImageArrayRotationAnimation {} {
        
        return
    }
    
    
    constructor {imageArray angleInfo totalAngle animationBehavior} {
        my initDefaults_ImageArrayRotationAnimation
        next $imageArray $angleInfo $animationBehavior
        my initImageArray $imageArray $angleInfo $totalAngle
    }
    

    method initImageArray {imageArray angleInfo totalAngle} {
        my variable expectedTotalFrames
        my jset expectedTotalFrames [jdiv $totalAngle [jint [[[my jget angleInfo] getAngleIncrementInfo] getAngleIncrement]]]
        [my jget angleInfo] adjustAngle 0
        if {[expr {$expectedTotalFrames != [my getSize]}]} {
            ::error [jexception Exception "Wrong Number of Frames"]
        }
    }
    

    method setImageArray {imageArray} {
        my [jsupermethod [self class] setImageArray] $imageArray
        [my jget angleInfo] adjustAngle 0
    }
}
jregisterclass {org.allbinary.animation.image.ImageArrayRotationAnimation} ::ImageArrayRotationAnimation

namespace eval ::ImageArrayRotationAnimation {
    proc createAnimation {anyType animationBehavior} {
        set imageRotationAnimationInfo $anyType
        return [::ImageArrayRotationAnimation new [$imageRotationAnimationInfo getImageArray] [$imageRotationAnimationInfo getAngleInfoP] [$imageRotationAnimationInfo getTotalAngle] $animationBehavior]
    }
}


