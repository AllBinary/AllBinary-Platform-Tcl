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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ReleaseHelper}

if {[info object isa class ::MultitouchReleaseHelper]} {
    oo::define ::MultitouchReleaseHelper superclass ::ReleaseHelper
} else {
oo::class create ::MultitouchReleaseHelper {
    superclass ::ReleaseHelper
}
}

oo::define ::MultitouchReleaseHelper {
    method initDefaults_MultitouchReleaseHelper {} {
    }
    method initFields_MultitouchReleaseHelper {} {
        return
    }
    
    constructor {touchButtonRecognizer} {
        my initDefaults_MultitouchReleaseHelper
        next $touchButtonRecognizer
        my initFields_MultitouchReleaseHelper
    }
    

    method release {touchButtonInput deviceId} {
        set cancelTouchButtonInput [[::CancelTouchButtonInputFactory::getInstance] getCancel $touchButtonInput]
        set nextTouchButtonInput {}
        set gameKeyEvent {}
        for {set index [jint [expr {[[[my jget touchButtonRecognizer] jget currentlyPressedTouchButtonSingleton] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set nextTouchButtonInput [[[my jget touchButtonRecognizer] jget currentlyPressedTouchButtonSingleton] get $index]
            if {[expr {$cancelTouchButtonInput eq $nextTouchButtonInput}]} {
                set gameKeyEvent [$nextTouchButtonInput getGameKeyEvent]
                [[my jget touchButtonRecognizer] jget upGameKeyEventHandler] fireEvent $gameKeyEvent
                [[[my jget touchButtonRecognizer] jget upGameKeyEventHandler] getInstanceForDevice $deviceId] fireEvent $gameKeyEvent
                [[my jget touchButtonRecognizer] jget currentlyPressedTouchButtonSingleton] removeAt $index
            }
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.MultitouchReleaseHelper} ::MultitouchReleaseHelper

namespace eval ::MultitouchReleaseHelper {
}


