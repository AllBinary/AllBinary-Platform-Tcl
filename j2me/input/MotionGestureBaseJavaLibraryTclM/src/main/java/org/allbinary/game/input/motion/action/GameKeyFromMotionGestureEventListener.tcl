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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CompleteMotionGestureInputEventListener}

if {[info object isa class ::GameKeyFromMotionGestureEventListener]} {
    oo::define ::GameKeyFromMotionGestureEventListener superclass ::CompleteMotionGestureInputEventListener
} else {
oo::class create ::GameKeyFromMotionGestureEventListener {
    superclass ::CompleteMotionGestureInputEventListener
}
}

oo::define ::GameKeyFromMotionGestureEventListener {
    method initDefaults_GameKeyFromMotionGestureEventListener {} {
        my variable logUtil previousGameKeyEvent
        set logUtil {}
        set previousGameKeyEvent {}
    }
    method initFields_GameKeyFromMotionGestureEventListener {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset previousGameKeyEvent [::GameKeyEvent::staticGet_NONE]
        return
    }

    constructor {} {
        my initDefaults_GameKeyFromMotionGestureEventListener
        next
        my initFields_GameKeyFromMotionGestureEventListener
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onCompleteMotionGestureInputEvent {completeMotionGestureInputEvent} {
        my variable previousGameKeyEvent
        try {
            set gameKeyCompleteMotionGestureInputEvent $completeMotionGestureInputEvent
            set gameKeyEvent [$gameKeyCompleteMotionGestureInputEvent getGameKeyEvent]
            if {[expr {$gameKeyEvent ne $previousGameKeyEvent}]} {
                if {[expr {$previousGameKeyEvent ne [::GameKeyEvent::staticGet_NONE]}]} {
                    [::UpGameKeyEventHandler::getInstance] fireEvent $previousGameKeyEvent
                }
                my jset previousGameKeyEvent $gameKeyEvent
                if {[expr {[expr {$gameKeyEvent ne {}}] && [expr {$gameKeyEvent ne [::GameKeyEvent::staticGet_NONE]}]}]} {
                    [::DownGameKeyEventHandler::getInstance] fireEvent $gameKeyEvent
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "onCompleteMotionGestureInputEvent" $e
        }
    }
}
jregisterclass {org.allbinary.game.input.motion.action.GameKeyFromMotionGestureEventListener} ::GameKeyFromMotionGestureEventListener

namespace eval ::GameKeyFromMotionGestureEventListener {
}


