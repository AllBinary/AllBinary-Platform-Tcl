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

if {[info object isa class ::BasicMotionGesturesHandler]} {
    oo::define ::BasicMotionGesturesHandler superclass ::BasicEventHandler
} else {
oo::class create ::BasicMotionGesturesHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::BasicMotionGesturesHandler {
    method initDefaults_BasicMotionGesturesHandler {} {
    }
    method initFields_BasicMotionGesturesHandler {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicMotionGesturesHandler
        next
        my initFields_BasicMotionGesturesHandler
    }
    

    method process {eventObject eventListenerInterface} {
        set baseMotionGestureEventListener $eventListenerInterface
        $baseMotionGestureEventListener onMotionGestureEvent $eventObject
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler} ::BasicMotionGesturesHandler

namespace eval ::BasicMotionGesturesHandler {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::BasicMotionGesturesHandler new]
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
        return [::BasicMotionGesturesHandler::staticGet_SINGLETON]
    }
}


