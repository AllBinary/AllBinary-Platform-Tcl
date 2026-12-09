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

if {[info object isa class ::MotionGestureEventListener]} {
    oo::define ::MotionGestureEventListener superclass ::JObject
} else {
oo::class create ::MotionGestureEventListener {
    superclass ::JObject
}
}

oo::define ::MotionGestureEventListener {
    method initDefaults_MotionGestureEventListener {} {
    }
    method initFields_MotionGestureEventListener {} {
        return
    }
    

    method onPressedMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onPressedMotionGestureEvent]
    }
    

    method onUpMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onUpMotionGestureEvent]
    }
    

    method onDownMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onDownMotionGestureEvent]
    }
    

    method onLeftMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onLeftMotionGestureEvent]
    }
    

    method onRightMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onRightMotionGestureEvent]
    }
    

    method onDiagonalDownRightMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onDiagonalDownRightMotionGestureEvent]
    }
    

    method onDiagonalDownLeftMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onDiagonalDownLeftMotionGestureEvent]
    }
    

    method onDiagonalUpRightMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onDiagonalUpRightMotionGestureEvent]
    }
    

    method onDiagonalUpLeftMotionGestureEvent {ev} {
        ::error [jexception AbstractMethodError onDiagonalUpLeftMotionGestureEvent]
    }
    

    method released {ev} {
        ::error [jexception AbstractMethodError released]
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.MotionGestureEventListener} ::MotionGestureEventListener {::BaseMotionGestureEventListener}

namespace eval ::MotionGestureEventListener {
}


