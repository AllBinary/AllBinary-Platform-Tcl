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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicMenuInputProcessor}

#In general allow scrolling of the menu and selection the center item
if {[info object isa class ::CommandFormInputProcessor]} {
    oo::define ::CommandFormInputProcessor superclass ::BasicMenuInputProcessor
} else {
oo::class create ::CommandFormInputProcessor {
    superclass ::BasicMenuInputProcessor
}
}

oo::define ::CommandFormInputProcessor {
    method initDefaults_CommandFormInputProcessor {} {
        my variable MOTION_GESTURE_SOURCE_ID CLICK_DELAY clickTimeHelper DOUBLE_CLICK_DELAY doubleClickTimeHelper isSingleKeyProcessing form hasPressed PROCESS_COMMAND NAME_LABEL
        set MOTION_GESTURE_SOURCE_ID 0
        set CLICK_DELAY 0
        set clickTimeHelper {}
        set DOUBLE_CLICK_DELAY 0
        set doubleClickTimeHelper {}
        set isSingleKeyProcessing false
        set form {}
        set hasPressed false
        set PROCESS_COMMAND {}
        set NAME_LABEL {}
    }
    method initFields_CommandFormInputProcessor {} {
        my jset MOTION_GESTURE_SOURCE_ID [[::GameKeyEventFactory::getInstance] jget MOTION_GESTURE_SOURCE_ID]
        my jset CLICK_DELAY 150
        my jset clickTimeHelper [::TimeDelayHelper new [my jget CLICK_DELAY]]
        my jset DOUBLE_CLICK_DELAY 1200
        my jset doubleClickTimeHelper [::TimeDelayHelper new [my jget DOUBLE_CLICK_DELAY]]
        my jset isSingleKeyProcessing [[::InputFeatureFactory::getInstance] isSingleKeyProcessing]
        
        my jset hasPressed false
        my jset PROCESS_COMMAND "processCommand"
        my jset NAME_LABEL " ScrollSelectionForm: "
        return
    }
    
    constructor {gameKeyEventList playerInputId gameCanvas form} {
        my initDefaults_CommandFormInputProcessor
        next $gameKeyEventList $playerInputId $gameCanvas
        my initFields_CommandFormInputProcessor
        my jset form $form
    }
    

    method processInput {key} {
        if {[expr {[expr {[expr {[expr {$key == [::Canvas::staticGet_LEFT]}] || [expr {$key == [::Canvas::staticGet_RIGHT]}]}] || [expr {$key == [::Canvas::staticGet_UP]}]}] || [expr {$key == [::Canvas::staticGet_DOWN]}]}]} {
            [::PrimaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
            [my jget form] processInputKey $key
            return 1
        } elseif {[expr {$key == [::Canvas::staticGet_FIRE]}]} {
            [::PrimaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
            return [my processCommand]
        }
        return 0
    }
    

    method processCommand {} {
        set commandCurrentSelectionForm [my jget form]
        set command [$commandCurrentSelectionForm getSelectedCommand]
        [my jget logUtil] putF [jstr $command] [self] [my jget PROCESS_COMMAND]
        set features [::Features::getInstance]
        set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
        if {[expr {[expr {[::SWTUtil::staticGet_isSWT] && [$features isFeature [$openGLFeatureFactory jget OPENGL]]}] && [expr {$command ne [[::GameCommandsFactory::getInstance] jget EXIT_COMMAND]}]}]} {
            [::CommandRunnable new [self] $command] run
        } else {
            [::PrimaryThreadPool::getInstance] runTask [::CommandRunnable new [self] $command]
        }
        if {[expr {$command eq [[::GameCommandsFactory::getInstance] jget QUIT_COMMAND]}]} {
            return [expr {-1}]
        } else {
            return 1
        }
    }
    

    method processInputList {} {
        try {
            set motionInputsIndex [my processMotionInputs]
            set list [my getGameKeyEventList]
            set size [$list size]
            set key 0
            set gameKeyEvent {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set gameKeyEvent [[$list jget objectArray] get $index]
                set key [$gameKeyEvent getKey]
                if {[expr {[$gameKeyEvent getSourceId] != [my jget MOTION_GESTURE_SOURCE_ID]}]} {
                    if {[expr {[my processInput $key] == 1}]} {
                        break
                    }
                }
            }
            my clear
            if {[expr {[expr {$size > 0}] || [expr {$motionInputsIndex >= 0}]}]} {
                return 1
            } else {
                return [expr {-1}]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget PROCESS_INPUT] $e
            return [expr {-1}]
        }
    }
    

    method processMotionInputs {} {
        set lastIndex [jint [expr {[[my jget motionGestureEventList] size] - 1}]]
        if {[expr {$lastIndex >= 0}]} {
            set motionGestureEvent [[[my jget motionGestureEventList] jget objectArray] get $lastIndex]
            my processMotionInput $motionGestureEvent
        }
        [my jget motionGestureEventList] clear
        return $lastIndex
    }
    

    method processMotionInput {motionGestureEvent} {
        my variable doubleClickTimeHelper form hasPressed
        set touchMotionGestureFactory [::TouchMotionGestureFactory::getInstance]
        set motionGestureInput [$motionGestureEvent getMotionGesture]
        if {[expr {$motionGestureInput eq [$touchMotionGestureFactory jget RELEASED]}]} {
            set point [$motionGestureEvent getCurrentPoint]
            if {[$form isInForm $point]} {
                set index [$form getSelectedIndexForPoint $point]
                if {[expr {$index != [expr {-1}]}]} {
                    [::PrimaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
                    if {[expr {$index == [$form getSelectedIndex]}]} {
                        if {[[my jget clickTimeHelper] isTimeTNT]} {
                            my processCommand
                        }
                    } else {
                        $form setSelectedIndex $index
                    }
                } else {
                }
            }
            if {$hasPressed} {
                if {[expr {![$doubleClickTimeHelper isTimeTNT]}]} {
                    [my jget logUtil] putF "Double Press" [self] [[my jget gameInputStrings] jget PROCESS_MOTION_INPUT]
                    my processCommand
                }
                $doubleClickTimeHelper jset delay [my jget DOUBLE_CLICK_DELAY]
                $doubleClickTimeHelper setStartTimeTNT
            }
            my jset hasPressed false
        } elseif {[expr {$motionGestureInput eq [$touchMotionGestureFactory jget PRESSED]}]} {
            $doubleClickTimeHelper jset delay 0
            my jset hasPressed true
        }
    }
    

    method toString {} {
        return [jstr [[[[::StringMaker new] append [my [jsupermethod [self class] toString]]] append [my jget NAME_LABEL]] append [jstr [my jget form]]]]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.CommandFormInputProcessor} ::CommandFormInputProcessor

namespace eval ::CommandFormInputProcessor {
}


