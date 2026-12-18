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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::SpriteIndexedAnimation]} {
    oo::define ::SpriteIndexedAnimation superclass ::IndexedAnimation
} else {
oo::class create ::SpriteIndexedAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::SpriteIndexedAnimation {
    method initDefaults_SpriteIndexedAnimation {} {
        my variable sprite image basicColorArray
        set sprite {}
        set image {}
        set basicColorArray {}
    }
    method initFields_SpriteIndexedAnimation {} {
        
        
        
        return
    }
    
    constructor {sprite image basicColorArray animationBehavior} {
        my initDefaults_SpriteIndexedAnimation
        next $animationBehavior
        my jset sprite $sprite
        my jset image $image
        my jset basicColorArray $basicColorArray
        if {[expr {[expr {[[my jget basicColorArray] length] != 0}] && [expr {[my getSize] != [[my jget basicColorArray] length]}]}]} {
            ::error [jexception Exception [jstr [[[[[::StringMaker new] append [[::CommonLabels::getInstance] jget TOTAL_LABEL]] appendint [my getSize]] append "!="] appendint [[my jget basicColorArray] length]]]]
        }
    }
    

    method getAnimationSize {} {
        return [my getSize]
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        my variable basicColorArray
        for {set index 0} {[expr {$index < [$basicColorArray length]}]} {jpostincr index 1} {
            if {[expr {$basicColor eq [$basicColorArray get $index]}]} {
                my setFrame $index
                break
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method getBasicColorP {} {
        my variable basicColorArray
        if {[expr {[$basicColorArray length] < [my getFrame]}]} {
            return [$basicColorArray get [my getFrame]]
        } else {
            return [[::BasicColorFactory::getInstance] jget WHITE]
        }
    }
    

    method paintFrame {graphics frame x y} {
        my variable sprite
        my setFrame $frame
        $sprite setPosition $x $y
        $sprite paint $graphics
    }
    

    method paintXY {graphics x y} {
        my variable sprite
        $sprite setPosition $x $y
        $sprite paint $graphics
    }
    

    method paint {graphics} {
        [my jget sprite] paint $graphics
    }
    

    method nextFrame {} {
        [my jget sprite] nextFrame
    }
    

    method previousFrame {} {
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
    

    method isLastFrame {} {
        if {[expr {[[my jget sprite] getFrame] == [jint [expr {[my getSize] - 1}]]}]} {
            return true
        } else {
            return false
        }
    }
    

    method getLastFrame {} {
        return [my getSize]
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method close {} {
    }
    

    method finalize {} {
    }
}
jregisterclass {org.allbinary.animation.image.sprite.SpriteIndexedAnimation} ::SpriteIndexedAnimation {::ColorCompositeInterface}

namespace eval ::SpriteIndexedAnimation {
}


