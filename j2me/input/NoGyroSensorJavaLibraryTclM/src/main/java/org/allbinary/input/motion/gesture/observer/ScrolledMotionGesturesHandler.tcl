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

if {[info object isa class ::ScrolledMotionGesturesHandler]} {
    oo::define ::ScrolledMotionGesturesHandler superclass ::BasicEventHandler
} else {
oo::class create ::ScrolledMotionGesturesHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::ScrolledMotionGesturesHandler {
    method initDefaults_ScrolledMotionGesturesHandler {} {
    }
    method initFields_ScrolledMotionGesturesHandler {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_ScrolledMotionGesturesHandler
        next
        my initFields_ScrolledMotionGesturesHandler
    }
    

    method process {eventObject eventListenerInterface} {
        set baseMotionGestureEventListener $eventListenerInterface
        $baseMotionGestureEventListener onScrolledMotionGestureEvent $eventObject
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler} ::ScrolledMotionGesturesHandler

namespace eval ::ScrolledMotionGesturesHandler {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::ScrolledMotionGesturesHandler new]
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
        return [::ScrolledMotionGesturesHandler::staticGet_SINGLETON]
    }
}


