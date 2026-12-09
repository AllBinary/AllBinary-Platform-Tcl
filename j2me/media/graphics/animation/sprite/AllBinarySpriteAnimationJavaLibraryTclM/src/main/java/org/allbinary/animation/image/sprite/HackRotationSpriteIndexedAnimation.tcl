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
# package org.allbinary.animation.image.sprite
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RotationAnimation}

if {[info object isa class ::HackRotationSpriteIndexedAnimation]} {
    oo::define ::HackRotationSpriteIndexedAnimation superclass ::RotationAnimation
} else {
oo::class create ::HackRotationSpriteIndexedAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::HackRotationSpriteIndexedAnimation {
    method initDefaults_HackRotationSpriteIndexedAnimation {} {
        my jset sprite {}
        my jset image {}
    }
    method initFields_HackRotationSpriteIndexedAnimation {} {
        
        
        return
    }
    
    constructor {sprite image angleInfo animationBehavior} {
        my initDefaults_HackRotationSpriteIndexedAnimation
        next $angleInfo [::CircularIndexUtil::createInstance [jdiv 360 [jint [[$angleInfo getAngleIncrementInfo] getAngleIncrement]]]] $animationBehavior
        my initFields_HackRotationSpriteIndexedAnimation
        my jset sprite $sprite
        my jset image $image
    }
    

    method getAnimationSize {} {
        return [my getSize]
    }
    

    method paintFrame {g frame x y} {
        my setFrame $frame
        my paintXY $g $x $y
    }
    

    method paintXY {g x y} {
        [my jget sprite] setPosition $x $y
        my paint $g
    }
    

    method paint {g} {
        [my jget sprite] paint $g
    }
    

    method nextRotation {} {
        [my jget sprite] nextFrame
    }
    

    method previousRotation {} {
        [my jget sprite] prevFrame
    }
    

    method getSize {} {
        return [[my jget sprite] getRawFrameCount]
    }
    

    method setFrame {frame} {
        [my jget sprite] setFrame $frame
    }
    
    method getFrame {args} {
        if {[llength $args] == 0} {
        return [[my jget sprite] getFrame]
            return
        }
        return [next {*}$args]
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
}
jregisterclass {org.allbinary.animation.image.sprite.HackRotationSpriteIndexedAnimation} ::HackRotationSpriteIndexedAnimation

namespace eval ::HackRotationSpriteIndexedAnimation {
}


