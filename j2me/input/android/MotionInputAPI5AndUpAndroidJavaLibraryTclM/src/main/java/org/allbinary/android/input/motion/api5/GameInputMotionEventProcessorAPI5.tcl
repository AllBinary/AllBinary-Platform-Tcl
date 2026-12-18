#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion.api5
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseGameInputMotionEventProcessor}

if {[info object isa class ::GameInputMotionEventProcessorAPI5]} {
    oo::define ::GameInputMotionEventProcessorAPI5 superclass ::BaseGameInputMotionEventProcessor
} else {
oo::class create ::GameInputMotionEventProcessorAPI5 {
    superclass ::BaseGameInputMotionEventProcessor
}
}

oo::define ::GameInputMotionEventProcessorAPI5 {
    method initDefaults_GameInputMotionEventProcessorAPI5 {} {
        my variable logUtil displayInfo motionRecognizerArray TOTAL_MINUS_ONE
        set logUtil {}
        set displayInfo {}
        set motionRecognizerArray {}
        set TOTAL_MINUS_ONE 0
    }
    method initFields_GameInputMotionEventProcessorAPI5 {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset displayInfo [::DisplayInfoSingleton::getInstance]
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_GameInputMotionEventProcessorAPI5
        next
        my initFields_GameInputMotionEventProcessorAPI5
        set size [[::GameInputMotionInfoAPI5::getInstance] jget MAX_POINTERS]
        my jset motionRecognizerArray [jarray $size {} {ClassOrInterfaceType}]
        my jset TOTAL_MINUS_ONE $size
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget motionRecognizerArray] set $index [::AllMotionRecognizer new]
        }
    }
    

    method isValid {pointerId} {
        if {[expr {$pointerId > [my jget TOTAL_MINUS_ONE]}]} {
            set message "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
            ::ForcedLogUtil::log [string cat $message [jstr $pointerId]] [self]
            return false
        } else {
            return true
        }
    }
    
    method process {args} {
        if {[llength $args] == 1} {
            lassign $args motionEvent
        my variable displayInfo motionRecognizerArray
        try {
            set action [$motionEvent getAction]
            set total [$motionRecognizerArray length]
            if {[expr {$total > [$motionEvent getPointerCount]}]} {
                set total [$motionEvent getPointerCount]
            } else {
                set message "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
                ::ForcedLogUtil::log [string cat $message [jstr [$motionEvent getPointerCount]]] [self]
            }
            set totalMinusOne [jint [expr {$total - 1}]]
            if {[expr {$action == [::MotionEvent::staticGet_ACTION_DOWN]}]} {
                for {set pointerIndex $totalMinusOne} {[expr {$pointerIndex >= 0}]} {jpostincr pointerIndex -1} {
                    set pointerId [$motionEvent getPointerId $pointerIndex]
                    if {[my isValid $pointerId]} {
                        set scalableListener [$displayInfo getScalableListener]
                        set x [jint [expr {[expr {[$motionEvent getX $pointerIndex] - [$displayInfo getLeft]}] / [$scalableListener getRatio [$displayInfo getRatio]]}]]
                        set y [jint [expr {[expr {[$motionEvent getY $pointerIndex] - [$displayInfo getTop]}] / [$scalableListener getRatio [$displayInfo getRatio]]}]]
                        [$motionRecognizerArray get $pointerId] processStartMotionEvent $x $y [$motionEvent getDeviceId] 0
                    }
                }
            } elseif {[expr {[expr {$action == [::MotionEvent::staticGet_ACTION_UP]}] || [expr {$action == [::MotionEvent::staticGet_ACTION_CANCEL]}]}]} {
                for {set pointerIndex $totalMinusOne} {[expr {$pointerIndex >= 0}]} {jpostincr pointerIndex -1} {
                    set pointerId [$motionEvent getPointerId $pointerIndex]
                    if {[my isValid $pointerId]} {
                        set scalableListener [$displayInfo getScalableListener]
                        set x [jint [expr {[expr {[$motionEvent getX $pointerIndex] - [$displayInfo getLeft]}] / [$scalableListener getRatio [$displayInfo getRatio]]}]]
                        set y [jint [expr {[expr {[$motionEvent getY $pointerIndex] - [$displayInfo getTop]}] / [$scalableListener getRatio [$displayInfo getRatio]]}]]
                        [$motionRecognizerArray get $pointerId] processEndMotionEvent $x $y [$motionEvent getDeviceId] 0
                    }
                }
            } elseif {[expr {$action == [::MotionEvent::staticGet_ACTION_MOVE]}]} {
                for {set pointerIndex $totalMinusOne} {[expr {$pointerIndex >= 0}]} {jpostincr pointerIndex -1} {
                    set pointerId [$motionEvent getPointerId $pointerIndex]
                    if {[my isValid $pointerId]} {
                        set scalableListener [$displayInfo getScalableListener]
                        set x [jint [expr {[expr {[$motionEvent getX $pointerIndex] - [$displayInfo getLeft]}] / [$scalableListener getRatio [$displayInfo getRatio]]}]]
                        set y [jint [expr {[expr {[$motionEvent getY $pointerIndex] - [$displayInfo getTop]}] / [$scalableListener getRatio [$displayInfo getRatio]]}]]
                        [$motionRecognizerArray get $pointerId] processDraggedMotionEvent $x $y [$motionEvent getDeviceId] 0
                    }
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5} ::GameInputMotionEventProcessorAPI5

namespace eval ::GameInputMotionEventProcessorAPI5 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        if {[expr {[::GameInputMotionEventProcessorAPI5::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::GameInputMotionEventProcessorAPI5::staticSet_instance [::GameInputMotionEventProcessorAPI5 new]
        }
        return [::GameInputMotionEventProcessorAPI5::staticGet_instance]
    }
}


