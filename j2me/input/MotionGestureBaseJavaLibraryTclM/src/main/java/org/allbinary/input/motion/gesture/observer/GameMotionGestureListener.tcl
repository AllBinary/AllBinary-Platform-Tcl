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

if {[info object isa class ::GameMotionGestureListener]} {
    oo::define ::GameMotionGestureListener superclass ::JObject
} else {
oo::class create ::GameMotionGestureListener {
    superclass ::JObject
}
}

oo::define ::GameMotionGestureListener {
    method initDefaults_GameMotionGestureListener {} {
        my variable logUtil commonStrings motionGestureCollection touchGestureCollection signed
        set logUtil {}
        set commonStrings {}
        set motionGestureCollection {}
        set touchGestureCollection {}
        set signed {}
    }
    method initFields_GameMotionGestureListener {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset motionGestureCollection [::BasicArrayListD new]
        my jset touchGestureCollection [::BasicArrayListD new]
        
        return
    }
    
    constructor {signed} {
        my initDefaults_GameMotionGestureListener
        next
        my initFields_GameMotionGestureListener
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
        [my jget touchGestureCollection] add [$ev getMotionGesture]
    }
    

    method released {ev} {
        my variable touchGestureCollection
        try {
            $touchGestureCollection add [$ev getMotionGesture]
            [my jget signed] onMotionGestureCompleted $touchGestureCollection
            $touchGestureCollection clear
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[my jget commonStrings] jget EXCEPTION_LABEL]
            $stringBuffer append [[::StringUtil::getInstance] toString1 [$ev getMotionGesture]]
            [my jget logUtil] put [jstr $stringBuffer] [self] "release" $e
        }
    }
    

    method onScrolledMotionGestureEvent {motionGestureEvent} {
    }
    

    method onMotionGestureEvent {ev} {
        my variable motionGestureCollection
        try {
            set motionGestureInput [$ev getMotionGesture]
            if {[expr {$motionGestureInput eq [[::TouchMotionGestureFactory::getInstance] jget PRESSED]}]} {
                my onPressedMotionGestureEvent $ev
            } elseif {[expr {$motionGestureInput eq [[::TouchMotionGestureFactory::getInstance] jget RELEASED]}]} {
                my released $ev
            } else {
                $motionGestureCollection add $motionGestureInput
                [my jget signed] onMotionGestureCompleted $motionGestureCollection
                $motionGestureCollection clear
                [my jget touchGestureCollection] clear
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[my jget commonStrings] jget EXCEPTION_LABEL]
            $stringBuffer append [[::StringUtil::getInstance] toString1 [$ev getMotionGesture]]
            [my jget logUtil] put [jstr $stringBuffer] [self] "onMotionGestureEvent" $e
        }
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.GameMotionGestureListener} ::GameMotionGestureListener {::MotionGestureEventListener}

namespace eval ::GameMotionGestureListener {
}


