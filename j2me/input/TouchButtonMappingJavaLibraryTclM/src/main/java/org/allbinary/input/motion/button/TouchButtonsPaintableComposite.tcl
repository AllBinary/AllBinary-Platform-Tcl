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
# package org.allbinary.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProcessPaintable}

if {[info object isa class ::TouchButtonsPaintableComposite]} {
    oo::define ::TouchButtonsPaintableComposite superclass ::ProcessPaintable
} else {
oo::class create ::TouchButtonsPaintableComposite {
    superclass ::ProcessPaintable
}
}

oo::define ::TouchButtonsPaintableComposite {
    method initDefaults_TouchButtonsPaintableComposite {} {
        my variable logUtil commonStrings inputMappingInterface touchButtonsPaintable timeHelper released METHOD_NAME RELEASE FAST_REPEAT IGNORE
        set logUtil {}
        set commonStrings {}
        set inputMappingInterface {}
        set touchButtonsPaintable {}
        set timeHelper {}
        set released false
        set METHOD_NAME {}
        set RELEASE {}
        set FAST_REPEAT {}
        set IGNORE {}
    }
    method initFields_TouchButtonsPaintableComposite {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        my jset timeHelper [::TimeDelayHelper new 250]
        my jset released true
        my jset METHOD_NAME "onCompleteMotionGestureInputEvent"
        my jset RELEASE "Ignoring: MotionGestureInput Release"
        my jset FAST_REPEAT "Ignoring: MotionGestureInput Repeated To Quickly"
        my jset IGNORE "Ignoring: Until Released"
        return
    }
    
    constructor {inputMappingInterface basicColor} {
        my initDefaults_TouchButtonsPaintableComposite
        next
        my initFields_TouchButtonsPaintableComposite
        my jset inputMappingInterface $inputMappingInterface
        [::CompleteMotionGestureInputEventHandler::getInstance] addListenerInterface [self]
        my jset touchButtonsPaintable [::TouchButtonsMappingPaintable new $basicColor]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onCompleteMotionGestureInputEvent {completeMotionGestureInputEvent} {
        my variable logUtil commonStrings released METHOD_NAME
        try {
            $logUtil putF [$commonStrings jget START] [self] "onCompleteMotionGestureInputEvent"
            set touchMotionGestureFactory [::TouchMotionGestureFactory::getInstance]
            set gameKeyCompleteMotionGestureInputEvent $completeMotionGestureInputEvent
            set gameKey [$gameKeyCompleteMotionGestureInputEvent getGameKey]
            set motionGestureInput [$completeMotionGestureInputEvent getMotionGestureInput]
            if {[expr {$motionGestureInput eq [$touchMotionGestureFactory jget RELEASED]}]} {
                $logUtil putF [my jget RELEASE] [self] $METHOD_NAME
                my jset released true
                return
            }
            if {[expr {[expr {$motionGestureInput eq [[::TouchMotionGestureFactory::getInstance] jget NO_MOTION]}] && [expr {![[my jget timeHelper] isTimeTNT]}]}]} {
                $logUtil putF [my jget FAST_REPEAT] [self] $METHOD_NAME
                return
            }
            if {[expr {!$released}]} {
                $logUtil putF [my jget IGNORE] [self] $METHOD_NAME
                return
            }
            my jset released false
            $logUtil putF [jstr [[[[[::StringMaker new] append "GameKey: "] append [[::StringUtil::getInstance] toString1 $gameKey]] append " MotionGestureInput: "] append [[::StringUtil::getInstance] toString1 $motionGestureInput]]] [self] $METHOD_NAME
            [my jget inputMappingInterface] processInputMapping $gameKey $motionGestureInput
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] $METHOD_NAME $e
        }
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [::CompleteMotionGestureInputEventHandler::getInstance] removeListener [self]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonsPaintableComposite} ::TouchButtonsPaintableComposite {::CompleteMotionGestureInputEventListenerInterface}

namespace eval ::TouchButtonsPaintableComposite {
}


