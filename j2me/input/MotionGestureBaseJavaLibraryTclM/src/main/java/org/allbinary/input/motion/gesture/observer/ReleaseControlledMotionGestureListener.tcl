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
# package org.allbinary.input.motion.gesture.observer

if {[info object isa class ::ReleaseControlledMotionGestureListener]} {
    oo::define ::ReleaseControlledMotionGestureListener superclass ::JObject
} else {
oo::class create ::ReleaseControlledMotionGestureListener {
    superclass ::JObject
}
}

oo::define ::ReleaseControlledMotionGestureListener {
    method initDefaults_ReleaseControlledMotionGestureListener {} {
        my variable logUtil commonStrings currentMotionGesture isMouseGestureOccurring motionGestureCollection signed
        set logUtil {}
        set commonStrings {}
        set currentMotionGesture {}
        set isMouseGestureOccurring false
        set motionGestureCollection {}
        set signed {}
    }
    method initFields_ReleaseControlledMotionGestureListener {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset currentMotionGesture [[::TouchMotionGestureFactory::getInstance] jget NO_MOTION]
        my jset isMouseGestureOccurring false
        my jset motionGestureCollection [::BasicArrayListD new]
        
        return
    }
    
    constructor {signed} {
        my initDefaults_ReleaseControlledMotionGestureListener
        next
        my initFields_ReleaseControlledMotionGestureListener
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset signed $signed
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[my jget commonStrings] jget NOT_IMPLEMENTED] [self]
    }
    

    method onUpMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onDownMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onLeftMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onRightMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onDiagonalDownRightMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onDiagonalDownLeftMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onDiagonalUpRightMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onDiagonalUpLeftMotionGestureEvent {ev} {
        my onMotionGestureEvent $ev
    }
    

    method onPressedMotionGestureEvent {ev} {
        my jset isMouseGestureOccurring true
        my jset currentMotionGesture [[::TouchMotionGestureFactory::getInstance] jget NO_MOTION]
        my onMotionGestureEvent $ev
    }
    

    method onScrolledMotionGestureEvent {motionGestureEvent} {
    }
    

    method released {ev} {
        my variable isMouseGestureOccurring motionGestureCollection
        try {
            if {[expr {$isMouseGestureOccurring == false}]} {
                return
            }
            my jset isMouseGestureOccurring false
            [my jget signed] onMotionGestureCompleted $motionGestureCollection
            $motionGestureCollection clear
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [jstr [[[::StringMaker new] append [[my jget commonStrings] jget EXCEPTION_LABEL]] append [[::StringUtil::getInstance] toString1 [$ev getMotionGesture]]]] [self] "release" $e
        }
    }
    

    method onMotionGestureEvent {ev} {
        my variable currentMotionGesture
        if {[expr {[my jget isMouseGestureOccurring] == false}]} {
            return
        }
        set motionGestureInput [$ev getMotionGesture]
        if {[expr {$motionGestureInput eq [[::TouchMotionGestureFactory::getInstance] jget PRESSED]}]} {
            my onPressedMotionGestureEvent $ev
        } elseif {[expr {$motionGestureInput eq [[::TouchMotionGestureFactory::getInstance] jget RELEASED]}]} {
            my released $ev
        } else {
            if {[expr {$currentMotionGesture ne $motionGestureInput}]} {
                my jset currentMotionGesture $motionGestureInput
                [my jget motionGestureCollection] add [$ev getMotionGesture]
            }
        }
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.ReleaseControlledMotionGestureListener} ::ReleaseControlledMotionGestureListener {::MotionGestureEventListener}

namespace eval ::ReleaseControlledMotionGestureListener {
}


