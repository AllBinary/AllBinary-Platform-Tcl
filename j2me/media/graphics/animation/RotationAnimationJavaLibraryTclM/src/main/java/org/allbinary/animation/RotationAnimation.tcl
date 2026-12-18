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
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::RotationAnimation]} {
    oo::define ::RotationAnimation superclass ::IndexedAnimation
} else {
oo::class create ::RotationAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::RotationAnimation {
    method initDefaults_RotationAnimation {} {
        my variable frameUtil directionUtil angleInfo circularIndexUtil
        set frameUtil {}
        set directionUtil {}
        set angleInfo {}
        set circularIndexUtil {}
    }
    method initFields_RotationAnimation {} {
        my jset frameUtil [::FrameUtil::getInstance]
        my jset directionUtil [::DirectionUtil::getInstance]
        
        
        return
    }
    
    constructor {angleInfo circularIndexUtil animationBehavior} {
        my initDefaults_RotationAnimation
        next $animationBehavior
        my initFields_RotationAnimation
        my jset angleInfo $angleInfo
        my jset circularIndexUtil $circularIndexUtil
    }
    

    method nextRotationX {} {
    }
    

    method previousRotationX {} {
    }
    

    method nextRotation {} {
        [my jget angleInfo] adjustAngle [[my jget circularIndexUtil] next]
    }
    

    method previousRotation {} {
        [my jget angleInfo] adjustAngle [[my jget circularIndexUtil] previous]
    }
    

    method nextRotationZ {} {
    }
    

    method previousRotationZ {} {
    }
    

    method setFrame {index} {
        my variable circularIndexUtil
        $circularIndexUtil setIndex $index
        set newFrame [$circularIndexUtil getIndex]
        [my jget angleInfo] adjustAngle $newFrame
    }
    

    method setFrameByDirection {direction} {
        set angle [[my jget directionUtil] getFrameAngle $direction]
        my adjustFrameToAngle $angle
    }
    

    method setFrameToAngle {angle} {
        my adjustFrameToAngle $angle
    }
    

    method adjustFrameToAngle {angle} {
        my adjustFrame [$angle getValue]
    }
    

    method adjustFrame {angle} {
        my setFrame [[my jget frameUtil] getFrameForAngle $angle [jint [[[my jget angleInfo] getAngleIncrementInfo] getAngleIncrement]]]
    }
    

    method getFrame {} {
        return [[my jget circularIndexUtil] getIndex]
    }
    

    method getSize {} {
        return [[my jget circularIndexUtil] getSize]
    }
    

    method getAngleInfoP {} {
        return [my jget angleInfo]
    }
    

    method toString {} {
        return [jstr [[[[[[::StringMaker new] append [my [jsupermethod [self class] toString]]] append "circularIndexUtil: "] append [jstr [my jget circularIndexUtil]]] append "angleInfo: "] append [jstr [my jget angleInfo]]]]
    }
}
jregisterclass {org.allbinary.animation.RotationAnimation} ::RotationAnimation {::RotationAnimationInterface}

namespace eval ::RotationAnimation {
}


