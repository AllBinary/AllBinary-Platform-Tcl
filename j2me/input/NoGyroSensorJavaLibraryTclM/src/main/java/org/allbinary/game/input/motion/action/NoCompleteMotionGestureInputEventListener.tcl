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
# package org.allbinary.game.input.motion.action

if {[info object isa class ::NoCompleteMotionGestureInputEventListener]} {
    oo::define ::NoCompleteMotionGestureInputEventListener superclass ::JObject
} else {
oo::class create ::NoCompleteMotionGestureInputEventListener {
    superclass ::JObject
}
}

oo::define ::NoCompleteMotionGestureInputEventListener {
    method initDefaults_NoCompleteMotionGestureInputEventListener {} {
    }
    method initFields_NoCompleteMotionGestureInputEventListener {} {
        return
    }
    
    constructor {} {
        my initDefaults_NoCompleteMotionGestureInputEventListener
        next
        my initFields_NoCompleteMotionGestureInputEventListener
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onCompleteMotionGestureInputEvent {completeMotionGestureInputEvent} {
    }
    
}
jregisterclass {org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener} ::NoCompleteMotionGestureInputEventListener {::CompleteMotionGestureInputEventListenerInterface}

namespace eval ::NoCompleteMotionGestureInputEventListener {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NoCompleteMotionGestureInputEventListener new]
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
        return [::NoCompleteMotionGestureInputEventListener::staticGet_instance]
    }
}


