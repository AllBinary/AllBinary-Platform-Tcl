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
# package org.allbinary.animation.vector
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::RectangleFilledAnimation]} {
    oo::define ::RectangleFilledAnimation superclass ::Animation
} else {
oo::class create ::RectangleFilledAnimation {
    superclass ::Animation
}
}

oo::define ::RectangleFilledAnimation {
    method initDefaults_RectangleFilledAnimation {} {
        my jset widthP 0
        my jset heightP 0
    }
    method initFields_RectangleFilledAnimation {} {
        
        
        return
    }
    
    constructor {width height basicColor} {
        my initDefaults_RectangleFilledAnimation
        next
        my initFields_RectangleFilledAnimation
        my jset widthP $width
        my jset heightP $height
        my setBasicColorP $basicColor
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        $graphics fillRect $x $y [my jget widthP] [my jget heightP]
    }
    

    method setWidth {width} {
        my jset widthP $width
    }
    

    method setHeight {height} {
        my jset heightP $height
    }
    

    method getBasicColorP {} {
        return [my [jsupermethod [self class] getBasicColorP]]
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        my [jsupermethod [self class] setBasicColorP] $basicColor
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.animation.vector.RectangleFilledAnimation} ::RectangleFilledAnimation {::ColorCompositeInterface}

namespace eval ::RectangleFilledAnimation {
}


