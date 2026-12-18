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
# package org.allbinary.media.image.comparison.motion
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MotionRectangles}

if {[info object isa class ::ConstrainedMotionRectangles]} {
    oo::define ::ConstrainedMotionRectangles superclass ::MotionRectangles
} else {
oo::class create ::ConstrainedMotionRectangles {
    superclass ::MotionRectangles
}
}

oo::define ::ConstrainedMotionRectangles {
    method initDefaults_ConstrainedMotionRectangles {} {
        my variable logUtil motionRectangleConstraintsInterface
        set logUtil {}
        set motionRectangleConstraintsInterface {}
    }
    method initFields_ConstrainedMotionRectangles {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {motionRectangleConstraintsInterface motionRectangles} {
        my initDefaults_ConstrainedMotionRectangles
        next [::ConstrainedMotionRectangles::staticGet_NAME] [$motionRectangles getImageComparisonResult]
        my initFields_ConstrainedMotionRectangles
        my setMotionRectangleConstraintsInterface $motionRectangleConstraintsInterface
    }
    

    method applyMotionRectangleConstraints {motionRectangles} {
        [my jget logUtil] putF [string cat "Start - Size Before: " [jstr [[$motionRectangles getVector] size]]] [self] "applyMotionRectangleConstraints"
        set bufferedImageArray [[$motionRectangles getImageComparisonResult] getBufferedImages]
        set bufferedImage [$bufferedImageArray get 1]
        set vector [::BasicArrayListD new]
        set vector2 [$motionRectangles getVector]
        set size [$vector2 size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set motionRectangle [$vector2 get $index]
            set rectangle [$motionRectangle getRectangle]
            set isTooSmall [[my getMotionRectangleConstraintsInterface] isTooSmall $rectangle]
            if {$isTooSmall} {
                continue
            }
            set isAreaTooSmall [[my getMotionRectangleConstraintsInterface] isAreaTooSmall $rectangle]
            if {$isAreaTooSmall} {
                continue
            }
            set isTooBig [[my getMotionRectangleConstraintsInterface] isTooBig $rectangle]
            if {$isTooBig} {
                continue
            }
            set isValid [[my getMotionRectangleConstraintsInterface] isValid [[my getImageComparisonResult] getFrameTwo] $bufferedImage [$motionRectangle getRectangle]]
            if {[expr {!$isValid}]} {
                continue
            }
            if {[expr {[expr {[expr {[expr {!$isTooSmall}] && [expr {!$isAreaTooSmall}]}] && [expr {!$isTooBig}]}] && $isValid}]} {
                $vector add $motionRectangle
            }
        }
        my setVector $vector
    }
    

    method getMotionRectangleConstraintsInterface {} {
        return [my jget motionRectangleConstraintsInterface]
    }
    

    method setMotionRectangleConstraintsInterface {motionRectangleConstraintsInterface} {
        my jset motionRectangleConstraintsInterface $motionRectangleConstraintsInterface
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.ConstrainedMotionRectangles} ::ConstrainedMotionRectangles

namespace eval ::ConstrainedMotionRectangles {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "constrainedMotionRectangles_"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


