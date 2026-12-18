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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::ImageAnimation]} {
    oo::define ::ImageAnimation superclass ::IndexedAnimation
} else {
oo::class create ::ImageAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::ImageAnimation {
    method initDefaults_ImageAnimation {} {
        my variable image anchor
        set image {}
        set anchor 0
    }
    method initFields_ImageAnimation {} {
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {image animationBehavior} {
        my initDefaults_ImageAnimation
        next $animationBehavior
        my initFields_ImageAnimation
        my jset image $image
    }
    

    method getAnimationSize {} {
        return [my getSize]
    }
    

    method nextFrame {} {
    }
    

    method previousFrame {} {
    }
    

    method setFrame {index} {
    }
    

    method getFrame {} {
        return 0
    }
    

    method getSize {} {
        return 1
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method paintXY {graphics x y} {
        $graphics drawImage [my jget image] $x $y [my jget anchor]
    }
    
    method getImage {args} {
        if {[llength $args] == 0} {
        return [my jget image]
            return
        }
        return [next {*}$args]
    }
    

    method close {} {
        [::DisposalUtil::getInstance] disposeImage [my jget image]
    }
    

    method finalize {} {
        [::DisposalUtil::getInstance] disposeImage [my jget image]
    }
}
jregisterclass {org.allbinary.animation.image.ImageAnimation} ::ImageAnimation

namespace eval ::ImageAnimation {
}


