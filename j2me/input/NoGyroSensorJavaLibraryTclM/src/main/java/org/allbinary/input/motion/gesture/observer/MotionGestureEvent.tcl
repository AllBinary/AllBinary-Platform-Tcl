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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::MotionGestureEvent]} {
    oo::define ::MotionGestureEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::MotionGestureEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::MotionGestureEvent {
    method initDefaults_MotionGestureEvent {} {
        my variable motionGesture id previousPoint currentPoint commonLabels
        set motionGesture {}
        set id 0
        set previousPoint {}
        set currentPoint {}
        set commonLabels {}
    }
    method initFields_MotionGestureEvent {} {
        my jset motionGesture [[::TouchMotionGestureFactory::getInstance] jget NO_MOTION]
        
        my jset previousPoint [[::PointFactory::getInstance] jget ZERO_ZERO]
        my jset currentPoint [[::PointFactory::getInstance] jget ZERO_ZERO]
        my jset commonLabels [::CommonLabels::getInstance]
        return
    }
    
    constructor {source id motionGesture} {
        my initDefaults_MotionGestureEvent
        next $source
        my initFields_MotionGestureEvent
        my jset id $id
        my setMotionGesture $motionGesture
    }
    

    method getMotionGesture {} {
        return [my jget motionGesture]
    }
    

    method setMotionGesture {motionGesture} {
        my jset motionGesture $motionGesture
    }
    

    method getPreviousPoint {} {
        return [my jget previousPoint]
    }
    

    method setPreviousPoint {previousPoint} {
        my jset previousPoint $previousPoint
    }
    

    method getCurrentPoint {} {
        return [my jget currentPoint]
    }
    

    method setCurrentPoint {currentPoint} {
        my jset currentPoint $currentPoint
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        set stringUtil [::StringUtil::getInstance]
        $stringBuffer append [$stringUtil toString1 [my jget motionGesture]]
        $stringBuffer append [[my jget commonLabels] jget CURRENT]
        $stringBuffer append [$stringUtil toString1 [my jget currentPoint]]
        $stringBuffer append [::MotionGestureEvent::staticGet_PREVIOUS]
        $stringBuffer append [$stringUtil toString1 [my jget previousPoint]]
        $stringBuffer append [::MotionGestureEvent::staticGet_HASHCODE]
        $stringBuffer appendint [[::TsUtil::getInstance] hashCode1 [self]]
        return [jstr $stringBuffer]
    }
    

    method getId {} {
        return [my jget id]
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.MotionGestureEvent} ::MotionGestureEvent

namespace eval ::MotionGestureEvent {
    variable PREVIOUSValue {}
    variable PREVIOUSSet 0
    proc staticGet_PREVIOUS {} {
        variable PREVIOUSValue
        variable PREVIOUSSet
        if {!$PREVIOUSSet} {
            set PREVIOUSSet 1
            set PREVIOUSValue " Previous: "
        }
        return $PREVIOUSValue
    }
    proc staticSet_PREVIOUS {value} {
        variable PREVIOUSValue
        variable PREVIOUSSet
        set PREVIOUSSet 1
        set PREVIOUSValue $value
    }
    variable HASHCODEValue {}
    variable HASHCODESet 0
    proc staticGet_HASHCODE {} {
        variable HASHCODEValue
        variable HASHCODESet
        if {!$HASHCODESet} {
            set HASHCODESet 1
            set HASHCODEValue " hashcode: "
        }
        return $HASHCODEValue
    }
    proc staticSet_HASHCODE {value} {
        variable HASHCODEValue
        variable HASHCODESet
        set HASHCODESet 1
        set HASHCODEValue $value
    }
}


