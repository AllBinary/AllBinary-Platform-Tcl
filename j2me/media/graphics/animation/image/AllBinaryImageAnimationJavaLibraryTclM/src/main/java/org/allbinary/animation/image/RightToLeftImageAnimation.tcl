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

if {[info object isa class ::RightToLeftImageAnimation]} {
    oo::define ::RightToLeftImageAnimation superclass ::ImageSegmentAnimation
} else {
oo::class create ::RightToLeftImageAnimation {
    superclass ::ImageSegmentAnimation
}
}

oo::define ::RightToLeftImageAnimation {
    method initDefaults_RightToLeftImageAnimation {} {
        my variable startWidth currentWidth anchor
        set startWidth 0
        set currentWidth 0
        set anchor 0
    }
    method initFields_RightToLeftImageAnimation {} {
        
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {image animationBehavior} {
        my initDefaults_RightToLeftImageAnimation
        next $image [::PrimitiveIntUtil::getArrayInstance] $animationBehavior
        my initFields_RightToLeftImageAnimation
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
        my variable startWidth
        my jset startWidth [jdiv [jint [expr {[my getDrawWidth] * [my getFrame]}]] [my getSize]]
        my jset currentWidth [jint [expr {[my getDrawWidth] - $startWidth}]]
    }
    

    method paintXY {graphics x y} {
        my variable startWidth
        $graphics drawRegion [my getImage] $startWidth [my getStartY] [my jget currentWidth] [my getDrawHeight] [::Sprite::staticGet_TRANS_NONE] [jint [expr {$x + $startWidth}]] $y [my jget anchor]
    }
}
jregisterclass {org.allbinary.animation.image.RightToLeftImageAnimation} ::RightToLeftImageAnimation

namespace eval ::RightToLeftImageAnimation {
}


