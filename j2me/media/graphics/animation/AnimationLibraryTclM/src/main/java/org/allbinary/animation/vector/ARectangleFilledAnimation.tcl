# Generated Code Do Not Modify
# package org.allbinary.animation.vector
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RectangleFilledAnimation}

if {[info object isa class ::ARectangleFilledAnimation]} {
    oo::define ::ARectangleFilledAnimation superclass ::RectangleFilledAnimation
} else {
oo::class create ::ARectangleFilledAnimation {
    superclass ::RectangleFilledAnimation
}
}

oo::define ::ARectangleFilledAnimation {
    method initDefaults_ARectangleFilledAnimation {} {
        my jset x 0
        my jset y 0
    }
    method initFields_ARectangleFilledAnimation {} {
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ARectangleFilledAnimation
        next 0 0 [[::BasicColorFactory::getInstance] jget BLACK]
        my initFields_ARectangleFilledAnimation
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics unusedX unusedY} {
        my [jsupermethod [self class] paintXY] $graphics [my jget x] [my jget y]
    }
}
jregisterclass {org.allbinary.animation.vector.ARectangleFilledAnimation} ::ARectangleFilledAnimation

namespace eval ::ARectangleFilledAnimation {
}


