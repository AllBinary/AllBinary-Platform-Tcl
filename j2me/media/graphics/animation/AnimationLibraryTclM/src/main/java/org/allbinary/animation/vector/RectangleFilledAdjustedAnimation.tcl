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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RectangleFilledAnimation}

if {[info object isa class ::RectangleFilledAdjustedAnimation]} {
    oo::define ::RectangleFilledAdjustedAnimation superclass ::RectangleFilledAnimation
} else {
oo::class create ::RectangleFilledAdjustedAnimation {
    superclass ::RectangleFilledAnimation
}
}

oo::define ::RectangleFilledAdjustedAnimation {
    method initDefaults_RectangleFilledAdjustedAnimation {} {
        my jset offsetX 0
        my jset offsetY 0
    }
    method initFields_RectangleFilledAdjustedAnimation {} {
        
        
        return
    }
    
    constructor {width height offsetX offsetY basicColor} {
        my initDefaults_RectangleFilledAdjustedAnimation
        next $width $height $basicColor
        my initFields_RectangleFilledAdjustedAnimation
        my jset offsetX $offsetX
        my jset offsetY $offsetY
        my setBasicColorP $basicColor
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
        my [jsupermethod [self class] paintXY] $graphics [jint [expr {$x + [my jget offsetX]}]] [jint [expr {$y + [my jget offsetY]}]]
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
jregisterclass {org.allbinary.animation.vector.RectangleFilledAdjustedAnimation} ::RectangleFilledAdjustedAnimation {::ColorCompositeInterface}

namespace eval ::RectangleFilledAdjustedAnimation {
}


