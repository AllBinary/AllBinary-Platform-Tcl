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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::MovedMotionGesturesHandler]} {
    oo::define ::MovedMotionGesturesHandler superclass ::BasicEventHandler
} else {
oo::class create ::MovedMotionGesturesHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::MovedMotionGesturesHandler {
    method initDefaults_MovedMotionGesturesHandler {} {
    }
    method initFields_MovedMotionGesturesHandler {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_MovedMotionGesturesHandler
        next
        my initFields_MovedMotionGesturesHandler
    }
    

    method process {eventObject eventListenerInterface} {
        set baseMotionGestureEventListener $eventListenerInterface
        $baseMotionGestureEventListener onMotionGestureEvent $eventObject
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler} ::MovedMotionGesturesHandler

namespace eval ::MovedMotionGesturesHandler {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::MovedMotionGesturesHandler new]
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
        return [::MovedMotionGesturesHandler::staticGet_SINGLETON]
    }
}


