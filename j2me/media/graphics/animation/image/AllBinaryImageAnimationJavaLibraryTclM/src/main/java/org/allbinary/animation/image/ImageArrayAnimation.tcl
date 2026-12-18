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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::ImageArrayAnimation]} {
    oo::define ::ImageArrayAnimation superclass ::IndexedAnimation
} else {
oo::class create ::ImageArrayAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::ImageArrayAnimation {
    method initDefaults_ImageArrayAnimation {} {
        my variable imageArray totalFrames circularIndexUtil anchor
        set imageArray {}
        set totalFrames 0
        set circularIndexUtil {}
        set anchor 0
    }
    method initFields_ImageArrayAnimation {} {
        my jset imageArray [::NullImage::staticGet_NULL_IMAGE_ARRAY]
        
        my jset circularIndexUtil [::CircularIndexUtil::staticGet_NULL_CIRCULAR_INDEX_UTIL]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {imageArray animationBehavior} {
        my initDefaults_ImageArrayAnimation
        next $animationBehavior
        my initFields_ImageArrayAnimation
        my setImageArray $imageArray
    }
    

    method getAnimationSize {} {
        return [my getSize]
    }
    

    method nextFrame {} {
        [my jget circularIndexUtil] next
    }
    

    method previousFrame {} {
        [my jget circularIndexUtil] previous
    }
    

    method setFrame {index} {
        [my jget circularIndexUtil] setIndex $index
    }
    

    method getFrame {} {
        return [[my jget circularIndexUtil] getIndex]
    }
    

    method getSize {} {
        return [my jget totalFrames]
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    
    method getImage {args} {
        if {[llength $args] == 1} {
            lassign $args index
        return [[my jget imageArray] get $index]
            return
        }
        return [next {*}$args]
    }
    

    method getImageArray {} {
        return [my jget imageArray]
    }
    

    method setImageArray {imageArray} {
        my variable totalFrames
        my jset imageArray $imageArray
        my jset totalFrames [$imageArray length]
        my jset circularIndexUtil [::CircularIndexUtil::createInstance $totalFrames]
    }
    

    method paintXY {graphics x y} {
        $graphics drawImage [[my jget imageArray] get [[my jget circularIndexUtil] getIndex]] $x $y [my jget anchor]
    }
}
jregisterclass {org.allbinary.animation.image.ImageArrayAnimation} ::ImageArrayAnimation

namespace eval ::ImageArrayAnimation {
}


