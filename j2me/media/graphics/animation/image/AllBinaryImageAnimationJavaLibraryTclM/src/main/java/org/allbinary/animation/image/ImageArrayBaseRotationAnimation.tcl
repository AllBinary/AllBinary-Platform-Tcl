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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RotationAnimation}

if {[info object isa class ::ImageArrayBaseRotationAnimation]} {
    oo::define ::ImageArrayBaseRotationAnimation superclass ::RotationAnimation
} else {
oo::class create ::ImageArrayBaseRotationAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::ImageArrayBaseRotationAnimation {
    method initDefaults_ImageArrayBaseRotationAnimation {} {
        my variable imageModifierUtil originalImageArray imageArray currentImage totalFrames anchor
        set imageModifierUtil {}
        set originalImageArray {}
        set imageArray {}
        set currentImage {}
        set totalFrames 0
        set anchor 0
    }
    method initFields_ImageArrayBaseRotationAnimation {} {
        my jset imageModifierUtil [::ImageModifierUtil::getInstanceOrCreate]
        
        my jset imageArray [::NullImage::staticGet_NULL_IMAGE_ARRAY]
        
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {originalImageArray angleInfo animationBehavior} {
        my initDefaults_ImageArrayBaseRotationAnimation
        next $angleInfo [::CircularIndexUtil::createInstance [jdiv 360 [jint [[$angleInfo getAngleIncrementInfo] getAngleIncrement]]]] $animationBehavior
        my initFields_ImageArrayBaseRotationAnimation
        my jset originalImageArray $originalImageArray
        my setImageArray [[my jget imageModifierUtil] getImageArray $originalImageArray]
        my jset currentImage [[my jget imageArray] get [[my jget circularIndexUtil] getIndex]]
    }
    

    method getAnimationSize {} {
        return [my getSize]
    }
    
    method setAlpha {args} {
        if {[llength $args] == 1} {
            lassign $args alpha
        my variable imageModifierUtil
        if {[expr {[my jget alphaP] != $alpha}]} {
            my [jsupermethod [self class] setAlpha] $alpha
            $imageModifierUtil reset
            set index [[my jget circularIndexUtil] getIndex]
            $imageModifierUtil setAlpha [[my jget originalImageArray] get $index] [[my jget imageArray] get $index] $index [my jget alphaP]
        }
            return
        }
        return [next {*}$args]
    }
    

    method nextRotation {} {
        my variable imageArray
        my [jsupermethod [self class] nextRotation]
        set index [[my jget circularIndexUtil] getIndex]
        [my jget imageModifierUtil] setAlpha [[my jget originalImageArray] get $index] [$imageArray get $index] $index [my jget alphaP]
        my jset currentImage [$imageArray get $index]
    }
    

    method previousRotation {} {
        my variable imageArray
        my [jsupermethod [self class] previousRotation]
        set index [[my jget circularIndexUtil] getIndex]
        [my jget imageModifierUtil] setAlpha [[my jget originalImageArray] get $index] [$imageArray get $index] $index [my jget alphaP]
        my jset currentImage [$imageArray get $index]
    }
    

    method setFrame {index2} {
        my variable imageArray
        my [jsupermethod [self class] setFrame] $index2
        set index [[my jget circularIndexUtil] getIndex]
        [my jget imageModifierUtil] setAlpha [[my jget originalImageArray] get $index] [$imageArray get $index] $index [my jget alphaP]
        my jset currentImage [$imageArray get $index]
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method setImageArray {imageArray} {
        my variable totalFrames
        my jset imageArray $imageArray
        my jset totalFrames [$imageArray length]
        my jset circularIndexUtil [::CircularIndexUtil::createInstance $totalFrames]
    }
    

    method paintXY {graphics x y} {
        $graphics drawImage [my jget currentImage] $x $y [my jget anchor]
    }
    

    method close {} {
        my variable originalImageArray imageArray
        set disposalUtil [::DisposalUtil::getInstance]
        set size2 [$imageArray length]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$imageArray get $index]
        }
        set size [$originalImageArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$originalImageArray get $index]
        }
        $disposalUtil disposeImage [my jget currentImage]
    }
    

    method finalize {} {
        my variable originalImageArray imageArray
        set disposalUtil [::DisposalUtil::getInstance]
        set size2 [$imageArray length]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$imageArray get $index]
        }
        set size [$originalImageArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$originalImageArray get $index]
        }
        $disposalUtil disposeImage [my jget currentImage]
    }
}
jregisterclass {org.allbinary.animation.image.ImageArrayBaseRotationAnimation} ::ImageArrayBaseRotationAnimation

namespace eval ::ImageArrayBaseRotationAnimation {
}


