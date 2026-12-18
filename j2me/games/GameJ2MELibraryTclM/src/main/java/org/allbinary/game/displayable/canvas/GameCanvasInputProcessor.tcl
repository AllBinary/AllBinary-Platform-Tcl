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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputProcessor}

if {[info object isa class ::GameCanvasInputProcessor]} {
    oo::define ::GameCanvasInputProcessor superclass ::InputProcessor
} else {
oo::class create ::GameCanvasInputProcessor {
    superclass ::InputProcessor
}
}

oo::define ::GameCanvasInputProcessor {
    method initDefaults_GameCanvasInputProcessor {} {
        my variable logUtil allBinaryGameCanvas downGameKeyEventHandler upGameKeyEventHandler downKeyEventHandler smallIntegerSingletonFactory inputToGameKeyMapping NONE gameKeyEventFactory
        set logUtil {}
        set allBinaryGameCanvas {}
        set downGameKeyEventHandler {}
        set upGameKeyEventHandler {}
        set downKeyEventHandler {}
        set smallIntegerSingletonFactory {}
        set inputToGameKeyMapping {}
        set NONE {}
        set gameKeyEventFactory {}
    }
    method initFields_GameCanvasInputProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset downGameKeyEventHandler [::DownGameKeyEventHandler::getInstance]
        my jset upGameKeyEventHandler [::UpGameKeyEventHandler::getInstance]
        my jset downKeyEventHandler [::DownKeyEventHandler::getInstance]
        my jset smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        my jset inputToGameKeyMapping [[[::PlatformInputMappingFactory::getInstance] getPersistentInputMappingInstance] getInputMapping]
        my jset NONE [[::GameKeyFactory::getInstance] jget NONE]
        my jset gameKeyEventFactory [::GameKeyEventFactory::getInstance]
        return
    }
    
    constructor {allBinaryGameCanvas} {
        my initDefaults_GameCanvasInputProcessor
        next
        my initFields_GameCanvasInputProcessor
        my jset allBinaryGameCanvas $allBinaryGameCanvas
        [my jget inputToGameKeyMapping] init [my jget allBinaryGameCanvas]
    }
    

    method keyPressedByDevice {keyCode deviceId} {
        my variable logUtil allBinaryGameCanvas downGameKeyEventHandler downKeyEventHandler
        try {
            set gameKey [[my jget inputToGameKeyMapping] getInstanceForCanvas $allBinaryGameCanvas $keyCode]
            if {[expr {$gameKey ne [my jget NONE]}]} {
                set gameKeyEvent [[my jget gameKeyEventFactory] getInstanceForInput $allBinaryGameCanvas $gameKey]
                $downGameKeyEventHandler fireEvent $gameKeyEvent
                [$downGameKeyEventHandler getInstanceForDevice $deviceId] fireEvent $gameKeyEvent
            } else {
                $logUtil putF [jstr [[[::StringMaker new] append [[my jget gameInputStrings] jget NO_KEY]] appendint $keyCode]] [self] [[my jget gameInputStrings] jget ADD_KEY_EVENT]
            }
            set keyCodeAsInteger [[my jget smallIntegerSingletonFactory] getAtNoThrow $keyCode]
            $downKeyEventHandler fireEventI $keyCodeAsInteger
            [$downKeyEventHandler getInstanceForDevice $deviceId] fireEventI $keyCodeAsInteger
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "Key Event Error" [self] [[my jget gameInputStrings] jget ADD_KEY_EVENT] $e
        }
    }
    
    method keyReleasedByDevice {args} {
        if {[llength $args] == 3} {
            lassign $args canvas keyCode deviceId
        my removeGameKeyEvent $canvas $keyCode $deviceId false
            return
        }
        return [next {*}$args]
    }
    

    method removeGameKeyEvent {canvas keyCode deviceId repeated} {
        my variable logUtil upGameKeyEventHandler
        try {
            set gameKey [[my jget inputToGameKeyMapping] getInstanceForCanvas $canvas $keyCode]
            if {[expr {$gameKey ne [my jget NONE]}]} {
                set gameKeyEventSourceInterface $canvas
                set gameKeyEvent [[my jget gameKeyEventFactory] getInstanceForInput $gameKeyEventSourceInterface $gameKey]
                $upGameKeyEventHandler fireEvent $gameKeyEvent
                [$upGameKeyEventHandler getInstanceForDevice $deviceId] fireEvent $gameKeyEvent
            } else {
                $logUtil putF [jstr [[[::StringMaker new] append [[my jget gameInputStrings] jget NO_KEY]] appendint $keyCode]] [self] [[my jget gameInputStrings] jget REMOVE_KEY_EVENT]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "Key Event Error" [self] [[my jget gameInputStrings] jget REMOVE_KEY_EVENT] $e
        }
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameCanvasInputProcessor} ::GameCanvasInputProcessor

namespace eval ::GameCanvasInputProcessor {
}


