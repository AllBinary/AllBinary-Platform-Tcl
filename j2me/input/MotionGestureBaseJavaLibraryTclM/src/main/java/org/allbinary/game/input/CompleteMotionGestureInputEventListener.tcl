# Generated Code Do Not Modify
# package org.allbinary.game.input

if {[info object isa class ::CompleteMotionGestureInputEventListener]} {
    oo::define ::CompleteMotionGestureInputEventListener superclass ::JObject
} else {
oo::class create ::CompleteMotionGestureInputEventListener {
    superclass ::JObject
}
}

oo::define ::CompleteMotionGestureInputEventListener {
    method initDefaults_CompleteMotionGestureInputEventListener {} {
    }
    method initFields_CompleteMotionGestureInputEventListener {} {
        return
    }

    constructor {} {
        my initDefaults_CompleteMotionGestureInputEventListener
        next
        my initFields_CompleteMotionGestureInputEventListener
    }
    

    method onEvent {eventObject} {
    }
    

    method onCompleteMotionGestureInputEvent {completeMotionGestureInputEvent} {
    }
}
jregisterclass {org.allbinary.game.input.CompleteMotionGestureInputEventListener} ::CompleteMotionGestureInputEventListener {::CompleteMotionGestureInputEventListenerInterface}

namespace eval ::CompleteMotionGestureInputEventListener {
}


