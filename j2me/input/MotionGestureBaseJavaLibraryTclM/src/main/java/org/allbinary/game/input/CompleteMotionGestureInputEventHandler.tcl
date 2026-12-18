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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::CompleteMotionGestureInputEventHandler]} {
    oo::define ::CompleteMotionGestureInputEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::CompleteMotionGestureInputEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::CompleteMotionGestureInputEventHandler {
    method initDefaults_CompleteMotionGestureInputEventHandler {} {
        my variable list
        set list {}
    }
    method initFields_CompleteMotionGestureInputEventHandler {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_CompleteMotionGestureInputEventHandler
        next
        my initFields_CompleteMotionGestureInputEventHandler
    }
    

    method addListener {completeMotionGestureInputEventListener} {
        my variable list
        if {[expr {![$list contains $completeMotionGestureInputEventListener]}]} {
            $list add $completeMotionGestureInputEventListener
        }
    }
    

    method removeAllListeners {} {
        [my jget list] clear
        my [jsupermethod [self class] removeAllListeners]
    }
    

    method removeListener {eventListenerInterface} {
        [my jget list] remove $eventListenerInterface
        my [jsupermethod [self class] removeListener] $eventListenerInterface
    }
    

    method fireEvent {eventObject} {
        my variable list
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            try {
                set completeMotionGestureInputEventListener [[$list jget objectArray] get $index]
                $completeMotionGestureInputEventListener onCompleteMotionGestureInputEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        my [jsupermethod [self class] fireEvent] $eventObject
    }
    

    method process {eventObject eventListenerInterface} {
        set completeMotionGestureInputEventListenerInterface $eventListenerInterface
        $completeMotionGestureInputEventListenerInterface onCompleteMotionGestureInputEvent $eventObject
    }
}
jregisterclass {org.allbinary.game.input.CompleteMotionGestureInputEventHandler} ::CompleteMotionGestureInputEventHandler

namespace eval ::CompleteMotionGestureInputEventHandler {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::CompleteMotionGestureInputEventHandler new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::CompleteMotionGestureInputEventHandler::staticGet_SINGLETON]
    }
}


