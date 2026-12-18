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

if {[info object isa class ::SimultaneousCompoundRotationAnimation]} {
    oo::define ::SimultaneousCompoundRotationAnimation superclass ::RotationAnimation
} else {
oo::class create ::SimultaneousCompoundRotationAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::SimultaneousCompoundRotationAnimation {
    method initDefaults_SimultaneousCompoundRotationAnimation {} {
        my variable animationInterfaceArray
        set animationInterfaceArray {}
    }
    method initFields_SimultaneousCompoundRotationAnimation {} {
        
        return
    }
    
    constructor {animationInterfaceArray animationBehavior} {
        my initDefaults_SimultaneousCompoundRotationAnimation
        next [::AngleInfo::getInstance [[::AngleFactory::getInstance] jget QUARTER_TOTAL_ANGLE]] [::CircularIndexUtil::createInstance 4] $animationBehavior
        my jset animationInterfaceArray $animationInterfaceArray
    }
    

    method setFrame {frameIndex} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] setFrame $frameIndex
        }
    }
    

    method getFrame {} {
        return [[[my jget animationInterfaceArray] get 0] getFrame]
    }
    

    method getAnimationSize {} {
        return [[[my jget animationInterfaceArray] get 0] getAnimationSize]
    }
    

    method getSize {} {
        return [[[my jget animationInterfaceArray] get 0] getSize]
    }
    

    method previousFrame {} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] previousFrame
        }
    }
    

    method nextFrame {} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] nextFrame
        }
    }
    

    method previousRotation {} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] previousRotation
        }
    }
    

    method nextRotation {} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] nextRotation
        }
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method paintXY {graphics x y} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] paintXY $graphics $x $y
        }
    }
    

    method paintThreedXYZ {graphics x y z} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] paintThreedXYZ $graphics $x $y $z
        }
    }
    

    method setFrameByDirection {direction} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] setFrameByDirection $direction
        }
    }
    

    method setFrameToAngle {angle} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] setFrameToAngle $angle
        }
    }
    

    method adjustFrameToAngle {newAngle} {
        my adjustFrame [$newAngle getValue]
    }
    

    method adjustFrame {angle} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] adjustFrame $angle
        }
    }
    

    method getAngleInfoP {} {
        return [[[my jget animationInterfaceArray] get 0] getAngleInfoP]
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
jregisterclass {org.allbinary.animation.compound.SimultaneousCompoundRotationAnimation} ::SimultaneousCompoundRotationAnimation

namespace eval ::SimultaneousCompoundRotationAnimation {
}


