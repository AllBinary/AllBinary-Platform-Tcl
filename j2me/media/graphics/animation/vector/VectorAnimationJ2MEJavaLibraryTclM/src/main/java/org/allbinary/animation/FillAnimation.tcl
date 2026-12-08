# Generated Code Do Not Modify
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::FillAnimation]} {
    oo::define ::FillAnimation superclass ::IndexedAnimation
} else {
oo::class create ::FillAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::FillAnimation {
    method initDefaults_FillAnimation {} {
        my jset pixelBuffer {}
        my jset width 0
        my jset height 0
    }
    method initFields_FillAnimation {} {
        
        
        
        return
    }
    
    constructor {pixelBuffer width height animationBehavior} {
        my initDefaults_FillAnimation
        next $animationBehavior
        my initFields_FillAnimation
        my jset width 100
        my jset height 100
        my jset pixelBuffer $pixelBuffer
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        set changed false
        if {[expr {[expr {[my getBasicColorP] eq {}}] || [expr {[junbox [my getBasicColorP] intValue] != [junbox $basicColor intValue]}]}]} {
            set changed true
        }
        my [jsupermethod [self class] setBasicColorP] $basicColor
        if {$changed} {
            my updateModifiers
        }
            return
        }
        return [next {*}$args]
    }
    

    method changeBasicColor {basicColor} {
        set changed false
        if {[expr {[expr {[my getChangeBasicColor] eq {}}] || [expr {[junbox [my getChangeBasicColor] intValue] != [junbox $basicColor intValue]}]}]} {
            set changed true
        }
        my [jsupermethod [self class] changeBasicColor] $basicColor
        if {$changed} {
            my updateModifiers
        }
    }
    

    method setAlpha {alpha} {
        set changed false
        if {[expr {[my jget alphaP] != $alpha}]} {
            set changed true
        }
        my [jsupermethod [self class] setAlpha] $alpha
        if {$changed} {
            my updateModifiers
        }
    }
    

    method setScale {scaleX scaleY} {
    }
    

    method setMaxScale {maxScaleX maxScaleY} {
    }
    

    method updateModifiers {} {
    }
    

    method paint {g} {
        $g drawRGB [my jget pixelBuffer] 0 [my jget width] 0 0 [my jget width] [my jget height] true
    }
}
jregisterclass {org.allbinary.animation.FillAnimation} ::FillAnimation

namespace eval ::FillAnimation {
}


