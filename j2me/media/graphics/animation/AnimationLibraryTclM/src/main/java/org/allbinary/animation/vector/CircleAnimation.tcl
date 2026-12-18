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

if {[info object isa class ::CircleAnimation]} {
    oo::define ::CircleAnimation superclass ::Animation
} else {
oo::class create ::CircleAnimation {
    superclass ::Animation
}
}

oo::define ::CircleAnimation {
    method initDefaults_CircleAnimation {} {
        my variable TOTAL_ANGLE width height
        set TOTAL_ANGLE 0
        set width 0
        set height 0
    }
    method initFields_CircleAnimation {} {
        my jset TOTAL_ANGLE [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]]
        
        
        return
    }
    
    constructor {width height basicColor} {
        my initDefaults_CircleAnimation
        next
        my initFields_CircleAnimation
        my jset width $width
        my jset height $height
        my setBasicColorP $basicColor
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        $graphics drawArc $x $y [my jget width] [my jget height] 0 [my jget TOTAL_ANGLE]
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
jregisterclass {org.allbinary.animation.vector.CircleAnimation} ::CircleAnimation {::ColorCompositeInterface}

namespace eval ::CircleAnimation {
}


