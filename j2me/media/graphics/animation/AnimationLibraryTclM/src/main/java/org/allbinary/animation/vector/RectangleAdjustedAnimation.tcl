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

if {[info object isa class ::RectangleAdjustedAnimation]} {
    oo::define ::RectangleAdjustedAnimation superclass ::Animation
} else {
oo::class create ::RectangleAdjustedAnimation {
    superclass ::Animation
}
}

oo::define ::RectangleAdjustedAnimation {
    method initDefaults_RectangleAdjustedAnimation {} {
        my jset width 0
        my jset height 0
        my jset offsetX 0
        my jset offsetY 0
    }
    method initFields_RectangleAdjustedAnimation {} {
        
        
        
        
        return
    }
    
    constructor {width height offsetX offsetY basicColor} {
        my initDefaults_RectangleAdjustedAnimation
        next
        my initFields_RectangleAdjustedAnimation
        my jset width $width
        my jset height $height
        my jset offsetX $offsetX
        my jset offsetY $offsetY
        my setBasicColorP $basicColor
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        $graphics drawRect [jint [expr {$x + [my jget offsetX]}]] [jint [expr {$y + [my jget offsetY]}]] [my jget width] [my jget height]
    }
    

    method setWidth {width} {
        my jset width $width
    }
    

    method setHeight {height} {
        my jset height $height
    }
    

    method setOffsetX {offsetX} {
        my jset offsetX $offsetX
    }
    

    method setOffsetY {offsetY} {
        my jset offsetY $offsetY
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
jregisterclass {org.allbinary.animation.vector.RectangleAdjustedAnimation} ::RectangleAdjustedAnimation {::ColorCompositeInterface}

namespace eval ::RectangleAdjustedAnimation {
}


