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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::SimultaneousCompoundIndexedAnimation]} {
    oo::define ::SimultaneousCompoundIndexedAnimation superclass ::IndexedAnimation
} else {
oo::class create ::SimultaneousCompoundIndexedAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::SimultaneousCompoundIndexedAnimation {
    method initDefaults_SimultaneousCompoundIndexedAnimation {} {
        my variable animationInterfaceArray
        set animationInterfaceArray {}
    }
    method initFields_SimultaneousCompoundIndexedAnimation {} {
        
        return
    }
    
    constructor {animationInterfaceArray animationBehavior} {
        my initDefaults_SimultaneousCompoundIndexedAnimation
        next $animationBehavior
        my jset animationInterfaceArray $animationInterfaceArray
    }
    

    method setFrame {frameIndex} {
        my variable animationInterfaceArray
        set indexedAnimation {}
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set indexedAnimation [$animationInterfaceArray get $index]
            $indexedAnimation setFrame $frameIndex
        }
    }
    

    method getFrame {} {
        set indexedAnimation [[my jget animationInterfaceArray] get 0]
        return [$indexedAnimation getFrame]
    }
    

    method getSize {} {
        set indexedAnimation [[my jget animationInterfaceArray] get 0]
        return [$indexedAnimation getSize]
    }
    

    method previousFrame {} {
        my variable animationInterfaceArray
        set indexedAnimation {}
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set indexedAnimation [$animationInterfaceArray get $index]
            $indexedAnimation previousFrame
        }
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method nextFrame {} {
        my variable animationInterfaceArray
        for {set index [$animationInterfaceArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$animationInterfaceArray get $index] nextFrame
        }
    }
    

    method paintXY {graphics x y} {
        my variable animationInterfaceArray
        set size [$animationInterfaceArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [$animationInterfaceArray get $index] paintXY $graphics $x $y
        }
    }
    

    method paintThreedXYZ {graphics x y z} {
        my variable animationInterfaceArray
        set size [$animationInterfaceArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [$animationInterfaceArray get $index] paintThreedXYZ $graphics $x $y $z
        }
    }
    

    method getAnimationInterfaceArray {} {
        return [my jget animationInterfaceArray]
    }
    

    method setAnimationInterfaceArray {animationInterfaceArray} {
        my jset animationInterfaceArray $animationInterfaceArray
    }
}
jregisterclass {org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation} ::SimultaneousCompoundIndexedAnimation

namespace eval ::SimultaneousCompoundIndexedAnimation {
}


