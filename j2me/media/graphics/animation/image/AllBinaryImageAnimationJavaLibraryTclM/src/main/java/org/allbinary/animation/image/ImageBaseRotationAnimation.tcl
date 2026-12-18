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
# package org.allbinary.animation.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RotationAnimation}

if {[info object isa class ::ImageBaseRotationAnimation]} {
    oo::define ::ImageBaseRotationAnimation superclass ::RotationAnimation
} else {
oo::class create ::ImageBaseRotationAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::ImageBaseRotationAnimation {
    method initDefaults_ImageBaseRotationAnimation {} {
        my variable image anchor
        set image {}
        set anchor 0
    }
    method initFields_ImageBaseRotationAnimation {} {
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {image angleInfo totalAngle animationBehavior} {
        my initDefaults_ImageBaseRotationAnimation
        next $angleInfo [::CircularIndexUtil::createInstance [jdiv $totalAngle [[$angleInfo getAngleIncrementInfo] getAngleIncrement]]] $animationBehavior
        my initFields_ImageBaseRotationAnimation
        my jset image $image
    }
    

    method getAnimationSize {} {
        return [my getSize]
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method paintXY {graphics x y} {
        $graphics drawImage [my jget image] $x $y [my jget anchor]
    }
    
    method getImage {args} {
        if {[llength $args] == 0} {
        return [my jget image]
            return
        }
        return [next {*}$args]
    }
    
    method getWidth {args} {
        if {[llength $args] == 0} {
        return [[my jget image] getWidth]
            return
        }
        return [next {*}$args]
    }
    
    method getHeight {args} {
        if {[llength $args] == 0} {
        return [[my jget image] getHeight]
            return
        }
        return [next {*}$args]
    }
    

    method close {} {
        [::DisposalUtil::getInstance] disposeImage [my jget image]
    }
    

    method finalize {} {
        [::DisposalUtil::getInstance] disposeImage [my jget image]
    }
}
jregisterclass {org.allbinary.animation.image.ImageBaseRotationAnimation} ::ImageBaseRotationAnimation

namespace eval ::ImageBaseRotationAnimation {
}


