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
# package org.allbinary.input.motion

if {[info object isa class ::CompleteMotionGestureInputToGameMotionGestureInput]} {
    oo::define ::CompleteMotionGestureInputToGameMotionGestureInput superclass ::JObject
} else {
oo::class create ::CompleteMotionGestureInputToGameMotionGestureInput {
    superclass ::JObject
}
}

oo::define ::CompleteMotionGestureInputToGameMotionGestureInput {
    method initDefaults_CompleteMotionGestureInputToGameMotionGestureInput {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_CompleteMotionGestureInputToGameMotionGestureInput {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_CompleteMotionGestureInputToGameMotionGestureInput
        next
        my initFields_CompleteMotionGestureInputToGameMotionGestureInput
    }
    
    

    method init {} {
        ::PreLogUtil::put "No Touch Button = No Compound Motion Gestures" [self] [[my jget commonStrings] jget INIT]
    }
}
jregisterclass {org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput} ::CompleteMotionGestureInputToGameMotionGestureInput

namespace eval ::CompleteMotionGestureInputToGameMotionGestureInput {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CompleteMotionGestureInputToGameMotionGestureInput new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::CompleteMotionGestureInputToGameMotionGestureInput::staticGet_instance]
    }
}


