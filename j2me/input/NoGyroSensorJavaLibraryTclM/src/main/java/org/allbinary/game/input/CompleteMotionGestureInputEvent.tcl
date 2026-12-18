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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::CompleteMotionGestureInputEvent]} {
    oo::define ::CompleteMotionGestureInputEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::CompleteMotionGestureInputEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::CompleteMotionGestureInputEvent {
    method initDefaults_CompleteMotionGestureInputEvent {} {
        my variable logUtil name motionGestureInput
        set logUtil {}
        set name {}
        set motionGestureInput {}
    }
    method initFields_CompleteMotionGestureInputEvent {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset name [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset motionGestureInput [[::TouchMotionGestureFactory::getInstance] jget NO_MOTION]
        return
    }
    
    constructor {name motionGestureInput} {
        my initDefaults_CompleteMotionGestureInputEvent
        next $motionGestureInput
        my initFields_CompleteMotionGestureInputEvent
        my setName $name
        try {
            my setMotionGestureInput $motionGestureInput
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "InputToGameKeyEventAction" $e
        }
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setMotionGestureInput {motionGestureInput} {
        my jset motionGestureInput $motionGestureInput
    }
    

    method getMotionGestureInput {} {
        return [my jget motionGestureInput]
    }
}
jregisterclass {org.allbinary.game.input.CompleteMotionGestureInputEvent} ::CompleteMotionGestureInputEvent {::CompleteMotionGestureInputInterface}

namespace eval ::CompleteMotionGestureInputEvent {
}


