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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CommandFormInputProcessor}

if {[info object isa class ::ImmediateCommandFormInputProcessor]} {
    oo::define ::ImmediateCommandFormInputProcessor superclass ::CommandFormInputProcessor
} else {
oo::class create ::ImmediateCommandFormInputProcessor {
    superclass ::CommandFormInputProcessor
}
}

oo::define ::ImmediateCommandFormInputProcessor {
    method initDefaults_ImmediateCommandFormInputProcessor {} {
        my variable timeHelper gameCommandCanvas
        set timeHelper {}
        set gameCommandCanvas {}
    }
    method initFields_ImmediateCommandFormInputProcessor {} {
        my jset timeHelper [::TimeDelayHelper new 25]
        
        return
    }
    
    constructor {gameKeyEventList playerInputId gameCommandCanvas form} {
        my initDefaults_ImmediateCommandFormInputProcessor
        next $gameKeyEventList $playerInputId $gameCommandCanvas $form
        my initFields_ImmediateCommandFormInputProcessor
        my jset gameCommandCanvas $gameCommandCanvas
    }
    

    method onPressGameKeyEvent {gameKeyEvent} {
        try {
            my [jsupermethod [self class] onPressGameKeyEvent] $gameKeyEvent
            if {[[my jget timeHelper] isTimeTNT]} {
                my processInputList
                [[my jget gameCommandCanvas] jget repaintBehavior] onChangeRepaint [my getCanvas]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget ON_PRESS_GAME_KEY] $e
        }
    }
    

    method onDownGameKeyEvent {gameKeyEvent} {
        try {
            my [jsupermethod [self class] onDownGameKeyEvent] $gameKeyEvent
            if {[[my jget timeHelper] isTimeTNT]} {
                my processInputList
                [[my jget gameCommandCanvas] jget repaintBehavior] onChangeRepaint [my getCanvas]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget ON_DOWN_GAME_KEY] $e
        }
    }
    

    method onUpGameKeyEvent {gameKeyEvent} {
        try {
            my [jsupermethod [self class] onUpGameKeyEvent] $gameKeyEvent
            if {[[my jget timeHelper] isTimeTNT]} {
                my processInputList
                [[my jget gameCommandCanvas] jget repaintBehavior] onChangeRepaint [my getCanvas]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget ON_UP_GAME_KEY] $e
        }
    }
    

    method onMotionGestureEvent {motionGestureEvent} {
        try {
            my [jsupermethod [self class] onMotionGestureEvent] $motionGestureEvent
            if {[[my jget timeHelper] isTimeTNT]} {
                my processInputList
                [[my jget gameCommandCanvas] jget repaintBehavior] onChangeRepaint [my getCanvas]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "onMotionGestureEvent" $e
        }
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor} ::ImmediateCommandFormInputProcessor

namespace eval ::ImmediateCommandFormInputProcessor {
}


