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

if {[info object isa class ::CircleFilledAnimation]} {
    oo::define ::CircleFilledAnimation superclass ::Animation
} else {
oo::class create ::CircleFilledAnimation {
    superclass ::Animation
}
}

oo::define ::CircleFilledAnimation {
    method initDefaults_CircleFilledAnimation {} {
        my jset width 0
        my jset height 0
    }
    method initFields_CircleFilledAnimation {} {
        
        
        return
    }
    
    constructor {width height basicColor} {
        my initDefaults_CircleFilledAnimation
        next
        my initFields_CircleFilledAnimation
        my jset width $width
        my jset height $height
        my setBasicColorP $basicColor
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        $graphics fillRect $x $y [my jget width] [my jget height]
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
jregisterclass {org.allbinary.animation.vector.CircleFilledAnimation} ::CircleFilledAnimation {::ColorCompositeInterface}

namespace eval ::CircleFilledAnimation {
}


