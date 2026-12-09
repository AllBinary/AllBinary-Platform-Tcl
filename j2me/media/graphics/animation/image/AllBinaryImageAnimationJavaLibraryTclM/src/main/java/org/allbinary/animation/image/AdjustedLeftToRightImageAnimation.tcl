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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LeftToRightImageAnimation}

if {[info object isa class ::AdjustedLeftToRightImageAnimation]} {
    oo::define ::AdjustedLeftToRightImageAnimation superclass ::LeftToRightImageAnimation
} else {
oo::class create ::AdjustedLeftToRightImageAnimation {
    superclass ::LeftToRightImageAnimation
}
}

oo::define ::AdjustedLeftToRightImageAnimation {
    method initDefaults_AdjustedLeftToRightImageAnimation {} {
        my jset dx 0
        my jset dy 0
    }
    method initFields_AdjustedLeftToRightImageAnimation {} {
        
        
        return
    }
    
    constructor {image sequenceArray dx dy animationBehavior} {
        my initDefaults_AdjustedLeftToRightImageAnimation
        next $image $sequenceArray $animationBehavior
        my initFields_AdjustedLeftToRightImageAnimation
        my init $dx $dy
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args dx dy
        my jset dx $dx
        my jset dy $dy
            return
        }
        return [next {*}$args]
    }
    

    method paintXY {graphics x y} {
        my [jsupermethod [self class] paintXY] $graphics [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
    }
}
jregisterclass {org.allbinary.animation.image.AdjustedLeftToRightImageAnimation} ::AdjustedLeftToRightImageAnimation

namespace eval ::AdjustedLeftToRightImageAnimation {
}


