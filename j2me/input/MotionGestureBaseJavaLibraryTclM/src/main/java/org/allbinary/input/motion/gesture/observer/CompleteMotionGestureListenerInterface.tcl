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

if {[info object isa class ::CompleteMotionGestureListenerInterface]} {
    oo::define ::CompleteMotionGestureListenerInterface superclass ::JObject
} else {
oo::class create ::CompleteMotionGestureListenerInterface {
    superclass ::JObject
}
}

oo::define ::CompleteMotionGestureListenerInterface {
    method initDefaults_CompleteMotionGestureListenerInterface {} {
    }
    method initFields_CompleteMotionGestureListenerInterface {} {
        return
    }
    

    method onMotionGestureCompleted {list} {
        ::error [jexception AbstractMethodError onMotionGestureCompleted]
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface} ::CompleteMotionGestureListenerInterface

namespace eval ::CompleteMotionGestureListenerInterface {
}


