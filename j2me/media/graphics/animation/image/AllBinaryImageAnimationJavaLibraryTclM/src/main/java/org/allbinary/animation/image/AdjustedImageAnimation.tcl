# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageAnimation}

if {[info object isa class ::AdjustedImageAnimation]} {
    oo::define ::AdjustedImageAnimation superclass ::ImageAnimation
} else {
oo::class create ::AdjustedImageAnimation {
    superclass ::ImageAnimation
}
}

oo::define ::AdjustedImageAnimation {
    method initDefaults_AdjustedImageAnimation {} {
        my jset dx 0
        my jset dy 0
    }
    method initFields_AdjustedImageAnimation {} {
        
        
        return
    }
    
    constructor {image dx dy animationBehavior} {
        my initDefaults_AdjustedImageAnimation
        next $image $animationBehavior
        my initFields_AdjustedImageAnimation
        my init $dx $dy
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args dx dy
        my setDx $dx
        my setDy $dy
            return
        }
        return [next {*}$args]
    }
    

    method paintXY {graphics x y} {
        my [jsupermethod [self class] paintXY] $graphics [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
    }
    

    method setDx {dx} {
        my jset dx $dx
    }
    

    method getDx {} {
        return [my jget dx]
    }
    

    method setDy {dy} {
        my jset dy $dy
    }
    

    method getDy {} {
        return [my jget dy]
    }
}
jregisterclass {org.allbinary.animation.image.AdjustedImageAnimation} ::AdjustedImageAnimation

namespace eval ::AdjustedImageAnimation {
}


