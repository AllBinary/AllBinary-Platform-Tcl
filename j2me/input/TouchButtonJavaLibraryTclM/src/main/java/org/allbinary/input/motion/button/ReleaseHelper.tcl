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

if {[info object isa class ::ReleaseHelper]} {
    oo::define ::ReleaseHelper superclass ::JObject
} else {
oo::class create ::ReleaseHelper {
    superclass ::JObject
}
}

oo::define ::ReleaseHelper {
    method initDefaults_ReleaseHelper {} {
        my variable touchButtonRecognizer
        set touchButtonRecognizer {}
    }
    method initFields_ReleaseHelper {} {
        
        return
    }
    
    constructor {touchButtonRecognizer} {
        my initDefaults_ReleaseHelper
        next
        my jset touchButtonRecognizer $touchButtonRecognizer
    }
    

    method release {touchButtonInput deviceId} {
        my variable touchButtonRecognizer
        set nextTouchButtonInput {}
        set gameKeyEvent {}
        for {set index [jint [expr {[[$touchButtonRecognizer jget currentlyPressedTouchButtonSingleton] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set nextTouchButtonInput [[$touchButtonRecognizer jget currentlyPressedTouchButtonSingleton] get $index]
            set gameKeyEvent [$nextTouchButtonInput getGameKeyEvent]
            [$touchButtonRecognizer jget upGameKeyEventHandler] fireEvent $gameKeyEvent
            [[$touchButtonRecognizer jget upGameKeyEventHandler] getInstanceForDevice $deviceId] fireEvent $gameKeyEvent
            [$touchButtonRecognizer jget currentlyPressedTouchButtonSingleton] removeAt $index
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.ReleaseHelper} ::ReleaseHelper

namespace eval ::ReleaseHelper {
}


