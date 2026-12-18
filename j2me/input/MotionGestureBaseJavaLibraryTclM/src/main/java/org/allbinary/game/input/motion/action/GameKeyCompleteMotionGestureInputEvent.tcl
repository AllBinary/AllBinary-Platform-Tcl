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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CompleteMotionGestureInputEvent}

if {[info object isa class ::GameKeyCompleteMotionGestureInputEvent]} {
    oo::define ::GameKeyCompleteMotionGestureInputEvent superclass ::CompleteMotionGestureInputEvent
} else {
oo::class create ::GameKeyCompleteMotionGestureInputEvent {
    superclass ::CompleteMotionGestureInputEvent
}
}

oo::define ::GameKeyCompleteMotionGestureInputEvent {
    method initDefaults_GameKeyCompleteMotionGestureInputEvent {} {
        my variable gameKeyEventFactory SOURCE_ID gameKey gameKeyEvent inputToGameKeyMapping
        set gameKeyEventFactory {}
        set SOURCE_ID 0
        set gameKey {}
        set gameKeyEvent {}
        set inputToGameKeyMapping {}
    }
    method initFields_GameKeyCompleteMotionGestureInputEvent {} {
        my jset gameKeyEventFactory [::GameKeyEventFactory::getInstance]
        my jset SOURCE_ID [[my jget gameKeyEventFactory] jget MOTION_GESTURE_SOURCE_ID]
        my jset gameKey [::GameKey::staticGet_NULL_GAME_KEY]
        my jset gameKeyEvent [::GameKeyEvent::staticGet_NONE]
        
        return
    }
    
    constructor {name motionGestureInput inputToGameKeyMapping} {
        my initDefaults_GameKeyCompleteMotionGestureInputEvent
        next $name $motionGestureInput
        my initFields_GameKeyCompleteMotionGestureInputEvent
        my jset inputToGameKeyMapping $inputToGameKeyMapping
        [::GameKeyCompleteMotionGestureInputEventFactory::getInstance] add [self]
        my update
    }
    

    method getSourceId {} {
        return [my jget SOURCE_ID]
    }
    

    method update {} {
        try {
            my setGameKey [[my jget inputToGameKeyMapping] getInstance [[my getMotionGestureInput] getId]]
            my setGameKeyEvent [[my jget gameKeyEventFactory] getInstanceForInput [self] [my getGameKey]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget UPDATE] $e
        }
    }
    

    method setGameKeyEvent {gameKeyEvent} {
        my jset gameKeyEvent $gameKeyEvent
    }
    

    method getGameKeyEvent {} {
        return [my jget gameKeyEvent]
    }
    

    method setGameKey {gameKey} {
        my jset gameKey $gameKey
    }
    

    method getGameKey {} {
        return [my jget gameKey]
    }
}
jregisterclass {org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent} ::GameKeyCompleteMotionGestureInputEvent {::GameKeyEventSourceInterface}

namespace eval ::GameKeyCompleteMotionGestureInputEvent {
}


