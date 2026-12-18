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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageSegmentAnimation}

if {[info object isa class ::TopToBottomImageAnimation]} {
    oo::define ::TopToBottomImageAnimation superclass ::ImageSegmentAnimation
} else {
oo::class create ::TopToBottomImageAnimation {
    superclass ::ImageSegmentAnimation
}
}

oo::define ::TopToBottomImageAnimation {
    method initDefaults_TopToBottomImageAnimation {} {
        my variable currentHeight anchor
        set currentHeight 0
        set anchor 0
    }
    method initFields_TopToBottomImageAnimation {} {
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {image sequenceArray animationBehavior} {
        my initDefaults_TopToBottomImageAnimation
        next $image $sequenceArray $animationBehavior
        my initFields_TopToBottomImageAnimation
        my jset currentHeight 0
        if {[expr {[[my getSequence] get 0] == [expr {-1}]}]} {
            my setFrame [jint [expr {[my getSize] - 1}]]
        }
    }
    

    method nextFrame {} {
        if {[expr {[[my getSequence] get 0] == [expr {-1}]}]} {
            my [jsupermethod [self class] previousFrame]
        } else {
            my [jsupermethod [self class] nextFrame]
        }
        my update
    }
    

    method previousFrame {} {
        if {[expr {[[my getSequence] get 0] == [expr {-1}]}]} {
            my [jsupermethod [self class] nextFrame]
        } else {
            my [jsupermethod [self class] previousFrame]
        }
        my update
    }
    

    method setFrame {index} {
        my [jsupermethod [self class] setFrame] $index
        my update
    }
    

    method update {} {
        my jset currentHeight [jdiv [jint [expr {[my getDrawHeight] * [my getFrame]}]] [my getSize]]
    }
    

    method paintXY {graphics x y} {
        $graphics drawRegion [my getImage] [my getStartX] [my getStartY] [my getDrawWidth] [my jget currentHeight] [::Sprite::staticGet_TRANS_NONE] $x $y [my jget anchor]
    }
}
jregisterclass {org.allbinary.animation.image.TopToBottomImageAnimation} ::TopToBottomImageAnimation

namespace eval ::TopToBottomImageAnimation {
}


