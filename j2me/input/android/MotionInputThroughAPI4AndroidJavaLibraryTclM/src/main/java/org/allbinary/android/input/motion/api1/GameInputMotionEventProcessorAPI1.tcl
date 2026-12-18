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
# package org.allbinary.android.input.motion.api1
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseGameInputMotionEventProcessor}

if {[info object isa class ::GameInputMotionEventProcessorAPI1]} {
    oo::define ::GameInputMotionEventProcessorAPI1 superclass ::BaseGameInputMotionEventProcessor
} else {
oo::class create ::GameInputMotionEventProcessorAPI1 {
    superclass ::BaseGameInputMotionEventProcessor
}
}

oo::define ::GameInputMotionEventProcessorAPI1 {
    method initDefaults_GameInputMotionEventProcessorAPI1 {} {
        my variable logUtil motionRecognizer
        set logUtil {}
        set motionRecognizer {}
    }
    method initFields_GameInputMotionEventProcessorAPI1 {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset motionRecognizer [::AllMotionRecognizer new]
        return
    }
    
    
    constructor {} {
        my initDefaults_GameInputMotionEventProcessorAPI1
        next
        my initFields_GameInputMotionEventProcessorAPI1
    }
    

    method process {motionEvent} {
        my variable motionRecognizer
        try {
            set x [jint [$motionEvent getX]]
            set y [jint [$motionEvent getY]]
            set action [$motionEvent getAction]
            if {[expr {$action == [::MotionEvent::staticGet_ACTION_DOWN]}]} {
                $motionRecognizer processStartMotionEvent $x $y [$motionEvent getDeviceId] 0
            } elseif {[expr {[expr {$action == [::MotionEvent::staticGet_ACTION_UP]}] || [expr {$action == [::MotionEvent::staticGet_ACTION_CANCEL]}]}]} {
                $motionRecognizer processEndMotionEvent $x $y [$motionEvent getDeviceId] 0
            } elseif {[expr {$action == [::MotionEvent::staticGet_ACTION_MOVE]}]} {
                $motionRecognizer processDraggedMotionEvent $x $y [$motionEvent getDeviceId] 0
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
        }
    }
}
jregisterclass {org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1} ::GameInputMotionEventProcessorAPI1

namespace eval ::GameInputMotionEventProcessorAPI1 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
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
        if {[expr {[::GameInputMotionEventProcessorAPI1::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::GameInputMotionEventProcessorAPI1::staticSet_instance [::GameInputMotionEventProcessorAPI1 new]
        }
        return [::GameInputMotionEventProcessorAPI1::staticGet_instance]
    }
}


