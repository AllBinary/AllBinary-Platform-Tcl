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

if {[info object isa class ::RectangleAnimation]} {
    oo::define ::RectangleAnimation superclass ::Animation
} else {
oo::class create ::RectangleAnimation {
    superclass ::Animation
}
}

oo::define ::RectangleAnimation {
    method initDefaults_RectangleAnimation {} {
        my jset width 0
        my jset height 0
    }
    method initFields_RectangleAnimation {} {
        
        
        return
    }
    
    constructor {width height basicColor} {
        my initDefaults_RectangleAnimation
        next
        my initFields_RectangleAnimation
        my jset width $width
        my jset height $height
        my setBasicColorP $basicColor
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        $graphics drawRect $x $y [my jget width] [my jget height]
    }
    

    method setWidth {width} {
        my jset width $width
    }
    

    method setHeight {height} {
        my jset height $height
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
jregisterclass {org.allbinary.animation.vector.RectangleAnimation} ::RectangleAnimation {::ColorCompositeInterface}

namespace eval ::RectangleAnimation {
}


