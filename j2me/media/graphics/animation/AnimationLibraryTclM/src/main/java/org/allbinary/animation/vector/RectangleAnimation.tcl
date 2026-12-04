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
    method initFields_RectangleAnimation {} {
        my jset width 0
        my jset height 0
        
        
        return
    }
    

    constructor {width height basicColor} {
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
        return [next]
    }
    

    method setBasicColorP {basicColor} {
        next $basicColor
    }
}

namespace eval ::RectangleAnimation {
}


