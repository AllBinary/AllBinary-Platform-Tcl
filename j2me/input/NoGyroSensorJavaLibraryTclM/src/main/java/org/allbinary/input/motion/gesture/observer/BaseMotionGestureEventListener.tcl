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

if {[info object isa class ::BaseMotionGestureEventListener]} {
    oo::define ::BaseMotionGestureEventListener superclass ::JObject
} else {
oo::class create ::BaseMotionGestureEventListener {
    superclass ::JObject
}
}

oo::define ::BaseMotionGestureEventListener {
    method initDefaults_BaseMotionGestureEventListener {} {
    }
    method initFields_BaseMotionGestureEventListener {} {
        return
    }
    

    method onMotionGestureEvent {motionGestureEvent} {
        ::error [jexception AbstractMethodError onMotionGestureEvent]
    }
    

    method onScrolledMotionGestureEvent {motionGestureEvent} {
        ::error [jexception AbstractMethodError onScrolledMotionGestureEvent]
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener} ::BaseMotionGestureEventListener {::EventListenerInterface}

namespace eval ::BaseMotionGestureEventListener {
}


