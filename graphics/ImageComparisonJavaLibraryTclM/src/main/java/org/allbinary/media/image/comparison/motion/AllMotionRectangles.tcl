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

if {[info object isa class ::AllMotionRectangles]} {
    oo::define ::AllMotionRectangles superclass ::MotionRectangles
} else {
oo::class create ::AllMotionRectangles {
    superclass ::MotionRectangles
}
}

oo::define ::AllMotionRectangles {
    method initDefaults_AllMotionRectangles {} {
    }
    method initFields_AllMotionRectangles {} {
        return
    }
    
    constructor {imageComparisonResult} {
        next [::AllMotionRectangles::staticGet_NAME] $imageComparisonResult
        my createMotionRectangles $imageComparisonResult
    }
    

    method createMotionRectangles {imageComparisonInfo} {
        set vector [$imageComparisonInfo getNonMatchingPixelVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set pixelDelta [$vector get $index]
            my addPixelDeltaToAMotionRectangle $pixelDelta
        }
    }
    

    method addPixelDeltaToExistingMotionRectangle {pixelDelta} {
        set vector [my getVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set motionRectangle [$vector get $index]
            if {[my shouldPixelDeltaPartOfMotionRectangle $motionRectangle $pixelDelta]} {
                set newWidth [jint [expr {[[$pixelDelta getPoint] getX] - [[$motionRectangle getRectangle] jget x]}]]
                set newHeight [jint [expr {[[$pixelDelta getPoint] getY] - [[$motionRectangle getRectangle] jget y]}]]
                if {[expr {$newWidth < [[$motionRectangle getRectangle] jget width]}]} {
                    set newWidth [[$motionRectangle getRectangle] jget width]
                }
                if {[expr {$newHeight < [[$motionRectangle getRectangle] jget height]}]} {
                    set newHeight [[$motionRectangle getRectangle] jget height]
                }
                [$motionRectangle getRectangle] setSize $newWidth $newHeight
                return true
            }
        }
        return false
    }
    

    method addPixelDeltaToAMotionRectangle {pixelDelta} {
        if {[expr {![my addPixelDeltaToExistingMotionRectangle $pixelDelta]}]} {
            set newRectangle [::Rectangle new [[$pixelDelta getPoint] getX] [[$pixelDelta getPoint] getY] 1 1]
            set motionRectangle [::MotionRectangle new $newRectangle]
            [$motionRectangle getPixelDeltaVector] add $pixelDelta
            [my getVector] add $motionRectangle
        }
    }
    

    method shouldPixelDeltaPartOfMotionRectangle {motionRectangle pixelDelta} {
        set isPixelLeftOfTheRectangle false
        if {[expr {[[$motionRectangle getRectangle] jget y] > [[$pixelDelta getPoint] getY]}]} {
            ::error [jexception Exception "PixelAboveTheRectangle"]
        }
        if {[expr {[[$motionRectangle getRectangle] jget x] > [[$pixelDelta getPoint] getX]}]} {
            set isPixelLeftOfTheRectangle true
        }
        if {[expr {!$isPixelLeftOfTheRectangle}]} {
            return [my isPixelDeltaLikelyPartOfMotionRectangle $motionRectangle $pixelDelta]
        }
        return false
    }
    

    method isPixelDeltaLikelyPartOfMotionRectangle {motionRectangle pixelDelta} {
        set maxX [jint [expr {[[$motionRectangle getRectangle] jget x] + [[$motionRectangle getRectangle] jget width]}]]
        set maxY [jint [expr {[[$motionRectangle getRectangle] jget y] + [[$motionRectangle getRectangle] jget height]}]]
        set horizontalDistance [jint [expr {[[$pixelDelta getPoint] getX] - $maxX}]]
        set verticalDistance [jint [expr {[[$pixelDelta getPoint] getY] - $maxY}]]
        if {[expr {[expr {$horizontalDistance < [my jget MAX_PIXEL_DISTANCE_THRESHOLD]}] && [expr {$verticalDistance < [my jget MAX_PIXEL_DISTANCE_THRESHOLD]}]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.AllMotionRectangles} ::AllMotionRectangles

namespace eval ::AllMotionRectangles {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "allMotionRectangles_"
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


