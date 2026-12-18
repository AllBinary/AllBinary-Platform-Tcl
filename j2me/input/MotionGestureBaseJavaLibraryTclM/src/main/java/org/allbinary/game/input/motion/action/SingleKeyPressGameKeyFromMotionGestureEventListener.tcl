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

if {[info object isa class ::SingleKeyPressGameKeyFromMotionGestureEventListener]} {
    oo::define ::SingleKeyPressGameKeyFromMotionGestureEventListener superclass ::CompleteMotionGestureInputEventListener
} else {
oo::class create ::SingleKeyPressGameKeyFromMotionGestureEventListener {
    superclass ::CompleteMotionGestureInputEventListener
}
}

oo::define ::SingleKeyPressGameKeyFromMotionGestureEventListener {
    method initDefaults_SingleKeyPressGameKeyFromMotionGestureEventListener {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_SingleKeyPressGameKeyFromMotionGestureEventListener {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_SingleKeyPressGameKeyFromMotionGestureEventListener
        next
        my initFields_SingleKeyPressGameKeyFromMotionGestureEventListener
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onCompleteMotionGestureInputEvent {completeMotionGestureInputEvent} {
        try {
            set gameKeyCompleteMotionGestureInputEvent $completeMotionGestureInputEvent
            set gameKeyEvent [$gameKeyCompleteMotionGestureInputEvent getGameKeyEvent]
            [::PressGameKeyEventHandler::getInstance] fireEvent $gameKeyEvent
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "onCompleteMotionGestureInputEvent" $e
        }
    }
}
jregisterclass {org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener} ::SingleKeyPressGameKeyFromMotionGestureEventListener

namespace eval ::SingleKeyPressGameKeyFromMotionGestureEventListener {
}


