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

if {[info object isa class ::AllMotionRecognizer]} {
    oo::define ::AllMotionRecognizer superclass ::JObject
} else {
oo::class create ::AllMotionRecognizer {
    superclass ::JObject
}
}

oo::define ::AllMotionRecognizer {
    method initDefaults_AllMotionRecognizer {} {
        my jset id 0
    }
    method initFields_AllMotionRecognizer {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_AllMotionRecognizer
        next
        my initFields_AllMotionRecognizer
        my jset id [jstaticinc ::AllMotionRecognizer index 1 true]
    }
    

    method processStartMotionEvent {x y deviceId modifiers} {
    }
    

    method processEndMotionEvent {x y deviceId modifiers} {
    }
    

    method processDraggedMotionEvent {x y deviceId modifiers} {
    }
    

    method processMovedMotionEvent {x y deviceId modifiers} {
    }
    

    method processScrolledMotionEvent {x y deviceId modifiers} {
    }
    

    method getId {} {
        return [my jget id]
    }
}
jregisterclass {org.allbinary.input.motion.AllMotionRecognizer} ::AllMotionRecognizer

namespace eval ::AllMotionRecognizer {
    variable indexValue {}
    variable indexSet 0
    proc staticGet_index {} {
        variable indexValue
        variable indexSet
        if {!$indexSet} {
            set indexSet 1
            set indexValue 0
        }
        return $indexValue
    }
    proc staticSet_index {value} {
        variable indexValue
        variable indexSet
        set indexSet 1
        set indexValue $value
    }
}


