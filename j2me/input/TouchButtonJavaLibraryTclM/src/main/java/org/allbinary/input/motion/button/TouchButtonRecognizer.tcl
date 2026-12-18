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

if {[info object isa class ::TouchButtonRecognizer]} {
    oo::define ::TouchButtonRecognizer superclass ::JObject
} else {
oo::class create ::TouchButtonRecognizer {
    superclass ::JObject
}
}

oo::define ::TouchButtonRecognizer {
    method initDefaults_TouchButtonRecognizer {} {
        my variable logUtil rectangleCollisionUtil upGameKeyEventHandler downGameKeyEventHandler lastPressedTouchButtonInput currentlyPressedTouchButtonSingleton releaseHelper
        set logUtil {}
        set rectangleCollisionUtil {}
        set upGameKeyEventHandler {}
        set downGameKeyEventHandler {}
        set lastPressedTouchButtonInput {}
        set currentlyPressedTouchButtonSingleton {}
        set releaseHelper {}
    }
    method initFields_TouchButtonRecognizer {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset rectangleCollisionUtil [::RectangleCollisionUtil::getInstance]
        my jset upGameKeyEventHandler [::UpGameKeyEventHandler::getInstance]
        my jset downGameKeyEventHandler [::DownGameKeyEventHandler::getInstance]
        my jset lastPressedTouchButtonInput [[::BasicTouchInputFactory::getInstance] jget NONE]
        my jset currentlyPressedTouchButtonSingleton [::CurrentlyPressedTouchButtonSingleton::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_TouchButtonRecognizer
        next
        my initFields_TouchButtonRecognizer
        if {[[::TouchScreenFactory::getInstance] isMultiTouch]} {
            my jset releaseHelper [::MultitouchReleaseHelper new [self]]
        } else {
            my jset releaseHelper [::ReleaseHelper new [self]]
        }
    }
    

    method processRelease {touchButtonInput deviceId} {
        my variable upGameKeyEventHandler
        [my jget releaseHelper] release $touchButtonInput $deviceId
        set gameKeyEvent [$touchButtonInput getGameKeyEvent]
        $upGameKeyEventHandler fireEvent $gameKeyEvent
        [$upGameKeyEventHandler getInstanceForDevice $deviceId] fireEvent $gameKeyEvent
        [my jget currentlyPressedTouchButtonSingleton] remove $touchButtonInput
    }
    

    method releaseTouchButtonInput {x y deviceId} {
        my variable lastPressedTouchButtonInput
        set touchButtonInput $lastPressedTouchButtonInput
        if {[[my jget currentlyPressedTouchButtonSingleton] contains $touchButtonInput]} {
            my jset lastPressedTouchButtonInput [[::BasicTouchInputFactory::getInstance] jget NONE]
            my processRelease $touchButtonInput $deviceId
            return true
        } else {
            set list [[::TouchButtonFactory::getInstance] getList]
            set rectangle {}
            set point {}
            set touchButton {}
            for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set touchButton [[$list jget objectArray] get $index]
                set rectangle [$touchButton getRectangle]
                set point [$rectangle getPoint]
                if {[[my jget rectangleCollisionUtil] isInside [$point getX] [$point getY] [$rectangle getMaxX] [$rectangle getMaxY] $x $y]} {
                    set touchButtonInput [$touchButton getTouchButtonInput]
                    my processRelease $touchButtonInput $deviceId
                    return true
                }
            }
        }
        return false
    }
    

    method pressTouchButtonInput {x y deviceId} {
        my variable downGameKeyEventHandler currentlyPressedTouchButtonSingleton
        set list [[::TouchButtonFactory::getInstance] getList]
        set rectangle {}
        set point {}
        set touchButton {}
        set touchButtonInput {}
        set gameKeyEvent {}
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set touchButton [[$list jget objectArray] get $index]
            set rectangle [$touchButton getRectangle]
            set point [$rectangle getPoint]
            if {[[my jget rectangleCollisionUtil] isInside [$point getX] [$point getY] [$rectangle getMaxX] [$rectangle getMaxY] $x $y]} {
                set touchButtonInput [$touchButton getTouchButtonInput]
                if {[expr {![$currentlyPressedTouchButtonSingleton contains $touchButtonInput]}]} {
                    [my jget releaseHelper] release $touchButtonInput $deviceId
                    my jset lastPressedTouchButtonInput $touchButtonInput
                    $currentlyPressedTouchButtonSingleton add $touchButtonInput
                    set gameKeyEvent [$touchButtonInput getGameKeyEvent]
                    $downGameKeyEventHandler fireEvent $gameKeyEvent
                    [$downGameKeyEventHandler getInstanceForDevice $deviceId] fireEvent $gameKeyEvent
                }
                return true
            }
        }
        return false
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonRecognizer} ::TouchButtonRecognizer

namespace eval ::TouchButtonRecognizer {
}


