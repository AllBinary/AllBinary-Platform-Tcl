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

if {[info object isa class ::ConsolidateMotionRectangles]} {
    oo::define ::ConsolidateMotionRectangles superclass ::MotionRectangles
} else {
oo::class create ::ConsolidateMotionRectangles {
    superclass ::MotionRectangles
}
}

oo::define ::ConsolidateMotionRectangles {
    method initDefaults_ConsolidateMotionRectangles {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ConsolidateMotionRectangles {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {motionRectangles} {
        my initDefaults_ConsolidateMotionRectangles
        next [::ConsolidateMotionRectangles::staticGet_NAME] [$motionRectangles getImageComparisonResult]
        my initFields_ConsolidateMotionRectangles
        set vector [$motionRectangles getVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set motionRectangle [$vector get $index]
            $vector add [$motionRectangle clone]
        }
        my consolidateMotionRectangles
    }
    

    method consolidateMotionRectangles {} {
        set vector [my getVector]
        [my jget logUtil] putF [string cat "Start - Size Before: " [jstr [$vector size]]] [self] "consolidateMotionRectangleConstraints"
        set removeVector [::BasicArrayListD new]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set motionRectangle [$vector get $index]
            for {set i [jint [expr {$index + 1}]]} {[expr {$i < [$vector size]}]} {jpostincr i 1} {
                set motionRectangle2 [$vector get $i]
                set rectangle [$motionRectangle getRectangle]
                set rectangle2 [$motionRectangle2 getRectangle]
                set x2 [jint [expr {[$rectangle jget x] + [$rectangle jget width]}]]
                set y2 [jint [expr {[$rectangle jget y] + [$rectangle jget height]}]]
                set rightX [jint [expr {[$rectangle2 jget x] + [$rectangle2 jget width]}]]
                set bottomY [jint [expr {[$rectangle2 jget y] + [$rectangle2 jget height]}]]
                if {[expr {[expr {[expr {[expr {[$rectangle jget x] <= [$rectangle2 jget x]}] && [expr {[$rectangle jget y] <= [$rectangle2 jget y]}]}] && [expr {$x2 >= $rightX}]}] && [expr {$y2 >= $bottomY}]}]} {
                    $removeVector add $motionRectangle2
                }
            }
        }
        my remove $removeVector
    }
    

    method remove {removeVector} {
        set vector [my getVector]
        set size [$removeVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $vector remove [$removeVector get $index]
        }
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.ConsolidateMotionRectangles} ::ConsolidateMotionRectangles

namespace eval ::ConsolidateMotionRectangles {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "consolidatedMotionRectangles_"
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


