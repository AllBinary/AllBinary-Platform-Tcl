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
# package org.allbinary.input.automation.module

if {[info object isa class ::ImageComparatorConstraints]} {
    oo::define ::ImageComparatorConstraints superclass ::JObject
} else {
oo::class create ::ImageComparatorConstraints {
    superclass ::JObject
}
}

oo::define ::ImageComparatorConstraints {
    method initDefaults_ImageComparatorConstraints {} {
        my variable logUtil avoidVector maxNonMatchingPixelDeltas doImageComparisonEveryNthFrame
        set logUtil {}
        set avoidVector {}
        set maxNonMatchingPixelDeltas 0
        set doImageComparisonEveryNthFrame 0
    }
    method initFields_ImageComparatorConstraints {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {doImageComparisonEveryNthFrame} {
        my initDefaults_ImageComparatorConstraints
        next
        my initFields_ImageComparatorConstraints
        my jset doImageComparisonEveryNthFrame $doImageComparisonEveryNthFrame
        my setAvoidVector [::BasicArrayListD new]
    }
    

    method getAvoidVector {} {
        return [my jget avoidVector]
    }
    

    method isColorAllowed {frame point color} {
        ::error [jexception RuntimeException {}]
    }
    
    method isCollisionWithAvoidRectangles {args} {
        if {[llength $args] == 1 && [joverload $args {Rectangle}]} {
            lassign $args rectangle
        set isCollsionWithAvoidRectangles false
        set avoidVector [my getAvoidVector]
        set size [$avoidVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set avoidRectangle [$avoidVector get $index]
            if {[::RectangleCollisionUtil::isCollision $avoidRectangle $rectangle]} {
                set isCollsionWithAvoidRectangles true
            }
        }
        return $isCollsionWithAvoidRectangles
            return
        }
        if {[llength $args] == 1 && [joverload $args {GPoint}]} {
            lassign $args point
        set isCollsionWithAvoidRectangles false
        set avoidVector [my getAvoidVector]
        set size [$avoidVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set avoidRectangle [$avoidVector get $index]
            if {[::RectangleCollisionUtil::isCollision $avoidRectangle $point]} {
                set isCollsionWithAvoidRectangles true
                break
            }
        }
        return $isCollsionWithAvoidRectangles
            return
        }
        return [next {*}$args]
    }
    
    

    method setAvoidVector {avoidVector} {
        my jset avoidVector $avoidVector
    }
    

    method getMaxNonMatchingPixelDeltas {} {
        return [my jget maxNonMatchingPixelDeltas]
    }
    

    method setMaxNonMatchingPixelDeltas {maxNonMatchingPixelDeltas} {
        my jset maxNonMatchingPixelDeltas $maxNonMatchingPixelDeltas
    }
    

    method isFrameAllowed {frame} {
        my variable doImageComparisonEveryNthFrame
        set remainder [jrem [jint [expr {$frame + 1}]] $doImageComparisonEveryNthFrame]
        [my jget logUtil] putF [string cat [string cat [string cat [string cat [string cat " Frame: " [jstr $frame]] " remainder: "] [jstr $remainder]] " this.doImageComparisonEveryNthFrame: "] [jstr $doImageComparisonEveryNthFrame]] [self] "isCollisionWithAvoidRectangles"
        if {[expr {$remainder == 0}]} {
            return true
        } else {
            return false
        }
    }
    

    method isImageValid {bufferedImage} {
        ::error [jexception RuntimeException {}]
    }
    

    method log {} {
        set avoidVector [my getAvoidVector]
        set size [$avoidVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set avoidRectangle [$avoidVector get $index]
            [my jget logUtil] putF [string cat "Avoid Rectangle: " [jstr $avoidRectangle]] [self] "log"
        }
    }
}
jregisterclass {org.allbinary.input.automation.module.ImageComparatorConstraints} ::ImageComparatorConstraints {::ImageComparatorConstraintsInterface}

namespace eval ::ImageComparatorConstraints {
}


