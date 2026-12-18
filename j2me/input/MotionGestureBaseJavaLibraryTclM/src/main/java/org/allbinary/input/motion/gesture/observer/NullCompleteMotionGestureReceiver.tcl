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
# package org.allbinary.input.motion.gesture.observer

if {[info object isa class ::NullCompleteMotionGestureReceiver]} {
    oo::define ::NullCompleteMotionGestureReceiver superclass ::JObject
} else {
oo::class create ::NullCompleteMotionGestureReceiver {
    superclass ::JObject
}
}

oo::define ::NullCompleteMotionGestureReceiver {
    method initDefaults_NullCompleteMotionGestureReceiver {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NullCompleteMotionGestureReceiver {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_NullCompleteMotionGestureReceiver
        next
        my initFields_NullCompleteMotionGestureReceiver
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF "Null Gesture Reciever" [self] [$commonStrings jget CONSTRUCTOR]
    }
    

    method onMotionGestureCompleted {list} {
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver} ::NullCompleteMotionGestureReceiver {::CompleteMotionGestureListenerInterface}

namespace eval ::NullCompleteMotionGestureReceiver {
}


