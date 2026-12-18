#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MotionEventProcessor}

if {[info object isa class ::BaseGameInputMotionEventProcessor]} {
    oo::define ::BaseGameInputMotionEventProcessor superclass ::MotionEventProcessor
} else {
oo::class create ::BaseGameInputMotionEventProcessor {
    superclass ::MotionEventProcessor
}
}

oo::define ::BaseGameInputMotionEventProcessor {
    method initDefaults_BaseGameInputMotionEventProcessor {} {
        my variable commonStrings gameMotionGestureListener
        set commonStrings {}
        set gameMotionGestureListener {}
    }
    method initFields_BaseGameInputMotionEventProcessor {} {
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_BaseGameInputMotionEventProcessor
        next
        my initFields_BaseGameInputMotionEventProcessor
        my jset gameMotionGestureListener [::GameMotionGestureListener new [::MotionGestureReceiveInterfaceFactory::getInstance]]
        my addListener
    }
    
    method process {args} {
        if {[llength $args] == 1} {
            lassign $args motionEvent
            return
        }
        return [next {*}$args]
    }
    

    method addListener {} {
        set motionGesturesHandler [::BasicMotionGesturesHandler::getInstance]
        $motionGesturesHandler addListenerInterface [my jget gameMotionGestureListener]
    }
}
jregisterclass {org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor} ::BaseGameInputMotionEventProcessor

namespace eval ::BaseGameInputMotionEventProcessor {
}


