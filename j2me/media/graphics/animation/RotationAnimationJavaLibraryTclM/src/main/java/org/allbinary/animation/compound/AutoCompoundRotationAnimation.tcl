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
# package org.allbinary.animation.compound
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RotationAnimation}

if {[info object isa class ::AutoCompoundRotationAnimation]} {
    oo::define ::AutoCompoundRotationAnimation superclass ::RotationAnimation
} else {
oo::class create ::AutoCompoundRotationAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::AutoCompoundRotationAnimation {
    method initDefaults_AutoCompoundRotationAnimation {} {
        my variable animationInterfaceArray
        set animationInterfaceArray {}
    }
    method initFields_AutoCompoundRotationAnimation {} {
        
        return
    }
    
    constructor {animationInterfaceArray animationBehavior} {
        my initDefaults_AutoCompoundRotationAnimation
        next [::AngleInfo::getInstance [[::AngleFactory::getInstance] jget QUARTER_TOTAL_ANGLE]] [::CircularIndexUtil::createInstance 4] $animationBehavior
        my jset animationInterfaceArray $animationInterfaceArray
        my jset circularIndexUtil [::CircularIndexUtil::createInstance [[my jget animationInterfaceArray] length]]
    }
    

    method setFrame {index} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] setFrame $index
    }
    

    method getFrame {} {
        return [[[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] getFrame]
    }
    

    method getAnimationSize {} {
        return [[[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] getAnimationSize]
    }
    

    method getSize {} {
        return [[[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] getSize]
    }
    

    method previousFrame {} {
        [my jget circularIndexUtil] previous
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] previousFrame
    }
    

    method nextFrame {} {
        [my jget circularIndexUtil] next
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] nextFrame
    }
    

    method previousRotation {} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] previousRotation
    }
    

    method nextRotation {} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] nextRotation
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method paintXY {graphics x y} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] paintXY $graphics $x $y
    }
    

    method paintThreedXYZ {graphics x y z} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] paintThreedXYZ $graphics $x $y $z
    }
    

    method getCurrentAnimation {} {
        return [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]]
    }
    

    method nextAnimation {} {
        set frame [my getFrame]
        [my jget circularIndexUtil] next
        my setFrame $frame
    }
    

    method previousAnimation {} {
        set frame [my getFrame]
        [my jget circularIndexUtil] previous
        my setFrame $frame
    }
    

    method setAnimation {index} {
        set frame [my getFrame]
        [my jget circularIndexUtil] setIndex $index
        my setFrame $frame
    }
    

    method setFrameByDirection {direction} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] setFrameByDirection $direction
    }
    

    method setFrameToAngle {angle} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] setFrameToAngle $angle
    }
    

    method adjustFrameToAngle {newAngle} {
        my adjustFrame [$newAngle getValue]
    }
    

    method adjustFrame {angle} {
        [[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] adjustFrame $angle
    }
    

    method getAngleInfoP {} {
        return [[[my jget animationInterfaceArray] get [[my jget circularIndexUtil] getIndex]] getAngleInfoP]
    }
    

    method getAnimationInterfaceArray {} {
        return [my jget animationInterfaceArray]
    }
    

    method setAnimationInterfaceArray {animationInterfaceArray} {
        my jset animationInterfaceArray $animationInterfaceArray
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] set $gl
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.animation.compound.AutoCompoundRotationAnimation} ::AutoCompoundRotationAnimation {::CompoundAnimationInterface}

namespace eval ::AutoCompoundRotationAnimation {
}


