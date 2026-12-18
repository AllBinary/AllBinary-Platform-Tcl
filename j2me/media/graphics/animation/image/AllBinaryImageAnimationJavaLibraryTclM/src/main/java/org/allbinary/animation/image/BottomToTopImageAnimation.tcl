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

if {[info object isa class ::BottomToTopImageAnimation]} {
    oo::define ::BottomToTopImageAnimation superclass ::ImageSegmentAnimation
} else {
oo::class create ::BottomToTopImageAnimation {
    superclass ::ImageSegmentAnimation
}
}

oo::define ::BottomToTopImageAnimation {
    method initDefaults_BottomToTopImageAnimation {} {
        my variable startHeight currentHeight anchor
        set startHeight 0
        set currentHeight 0
        set anchor 0
    }
    method initFields_BottomToTopImageAnimation {} {
        
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {image animationBehavior} {
        my initDefaults_BottomToTopImageAnimation
        next $image [::PrimitiveIntUtil::getArrayInstance] $animationBehavior
        my initFields_BottomToTopImageAnimation
        my setFrame [jint [expr {[my getSize] - 1}]]
    }
    

    method nextFrame {} {
        my [jsupermethod [self class] previousFrame]
        my update
    }
    

    method previousFrame {} {
        my [jsupermethod [self class] nextFrame]
        my update
    }
    

    method setFrame {index} {
        my [jsupermethod [self class] setFrame] $index
        my update
    }
    

    method update {} {
        my variable startHeight
        my jset startHeight [jdiv [jint [expr {[my getDrawHeight] * [my getFrame]}]] [my getSize]]
        my jset currentHeight [jint [expr {[my getDrawHeight] - $startHeight}]]
    }
    

    method paintXY {graphics x y} {
        my variable startHeight
        $graphics drawRegion [my getImage] [my getStartX] $startHeight [my getDrawWidth] [my jget currentHeight] [::Sprite::staticGet_TRANS_NONE] $x [jint [expr {$y + $startHeight}]] [my jget anchor]
    }
}
jregisterclass {org.allbinary.animation.image.BottomToTopImageAnimation} ::BottomToTopImageAnimation

namespace eval ::BottomToTopImageAnimation {
}


