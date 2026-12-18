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
# package org.allbinary.input.motion
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MotionRecognizer}

if {[info object isa class ::AllMotionRecognizer]} {
    oo::define ::AllMotionRecognizer superclass ::MotionRecognizer
} else {
oo::class create ::AllMotionRecognizer {
    superclass ::MotionRecognizer
}
}

oo::define ::AllMotionRecognizer {
    method initDefaults_AllMotionRecognizer {} {
        my variable logUtil motionGestureRecognizer touchButtonProcessing touchButtonRecognizer id lastX lastY
        set logUtil {}
        set motionGestureRecognizer {}
        set touchButtonProcessing false
        set touchButtonRecognizer {}
        set id 0
        set lastX 0
        set lastY 0
    }
    method initFields_AllMotionRecognizer {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset touchButtonProcessing false
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_AllMotionRecognizer
        next
        my initFields_AllMotionRecognizer
        my jset id [jstaticinc ::AllMotionRecognizer index 1 true]
        my jset motionGestureRecognizer [::MotionGestureRecognizer new [my jget id]]
        my jset touchButtonRecognizer [::TouchButtonRecognizer new]
    }
    

    method processStartMotionEvent {x y deviceId modifiers} {
        my variable touchButtonProcessing
        if {[[my jget touchButtonRecognizer] pressTouchButtonInput $x $y $deviceId]} {
            my jset touchButtonProcessing true
        }
        if {[expr {!$touchButtonProcessing}]} {
            set point [[::AllMotionRecognizer::staticGet_pointCircularPool] getNextInstance]
            $point setX $x
            $point setY $y
            [my jget motionGestureRecognizer] processPressedMotionEvent $point $deviceId $modifiers
        }
    }
    

    method processEndMotionEvent {x y deviceId modifiers} {
        my variable touchButtonProcessing
        if {[[my jget touchButtonRecognizer] releaseTouchButtonInput $x $y $deviceId]} {
        }
        if {[expr {!$touchButtonProcessing}]} {
            set point [[::AllMotionRecognizer::staticGet_pointCircularPool] getNextInstance]
            $point setX $x
            $point setY $y
            [my jget motionGestureRecognizer] processReleasedMotionEvent $point $deviceId $modifiers
        }
        if {$touchButtonProcessing} {
            my jset touchButtonProcessing false
        }
    }
    
    method processDraggedMotionEvent {args} {
        if {[llength $args] == 4} {
            lassign $args x y deviceId modifiers
        my variable touchButtonProcessing
        if {$touchButtonProcessing} {
            [my jget touchButtonRecognizer] pressTouchButtonInput $x $y $deviceId
        }
        if {[expr {!$touchButtonProcessing}]} {
            set point [[::AllMotionRecognizer::staticGet_pointCircularPool] getNextInstance]
            $point setX $x
            $point setY $y
            [my jget motionGestureRecognizer] processDraggedMotionEvent $point $deviceId $modifiers
        }
            return
        }
        return [next {*}$args]
    }
    
    method processMovedMotionEvent {args} {
        if {[llength $args] == 4} {
            lassign $args x y deviceId modifiers
        my variable lastX lastY
        if {[expr {[expr {$x != $lastX}] || [expr {$y != $lastY}]}]} {
            my jset lastX $x
            my jset lastY $y
            set point [[::AllMotionRecognizer::staticGet_pointCircularPool] getNextInstance]
            $point setX $x
            $point setY $y
            [my jget motionGestureRecognizer] processMovedMotionEvent $point $deviceId $modifiers
        }
            return
        }
        return [next {*}$args]
    }
    
    method processScrolledMotionEvent {args} {
        if {[llength $args] == 4} {
            lassign $args x y deviceId modifiers
        set point [[::AllMotionRecognizer::staticGet_pointCircularPool] getNextInstance]
        $point setX $x
        $point setY $y
        [my jget motionGestureRecognizer] processScrolledMotionEvent $point $deviceId $modifiers
            return
        }
        return [next {*}$args]
    }
    

    method getMotionGestureRecognizer {} {
        return [my jget motionGestureRecognizer]
    }
}
jregisterclass {org.allbinary.input.motion.AllMotionRecognizer} ::AllMotionRecognizer

namespace eval ::AllMotionRecognizer {
    variable indexValue {}
    variable indexSet 0
    proc staticGet_index {} {
        variable indexValue
        variable indexSet
        if {!$indexSet} {
            set indexSet 1
            set indexValue 0
        }
        return $indexValue
    }
    proc staticSet_index {value} {
        variable indexValue
        variable indexSet
        set indexSet 1
        set indexValue $value
    }
    variable pointCircularPoolValue {}
    variable pointCircularPoolSet 0
    proc staticGet_pointCircularPool {} {
        variable pointCircularPoolValue
        variable pointCircularPoolSet
        if {!$pointCircularPoolSet} {
            set pointCircularPoolSet 1
            set pointCircularPoolValue [::GPointCircularPool new 40]
        }
        return $pointCircularPoolValue
    }
    proc staticSet_pointCircularPool {value} {
        variable pointCircularPoolValue
        variable pointCircularPoolSet
        set pointCircularPoolSet 1
        set pointCircularPoolValue $value
    }
}


