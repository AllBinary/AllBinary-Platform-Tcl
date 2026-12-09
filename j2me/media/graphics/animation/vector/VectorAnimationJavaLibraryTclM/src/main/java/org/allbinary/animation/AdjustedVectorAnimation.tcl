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
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::VectorAnimation}

if {[info object isa class ::AdjustedVectorAnimation]} {
    oo::define ::AdjustedVectorAnimation superclass ::VectorAnimation
} else {
oo::class create ::AdjustedVectorAnimation {
    superclass ::VectorAnimation
}
}

oo::define ::AdjustedVectorAnimation {
    method initDefaults_AdjustedVectorAnimation {} {
        my jset dx 0
        my jset dy 0
    }
    method initFields_AdjustedVectorAnimation {} {
        
        
        return
    }
    
    constructor {currentPoints basicColor dx dy animationBehavior} {
        my initDefaults_AdjustedVectorAnimation
        next $currentPoints $basicColor $animationBehavior
        my initFields_AdjustedVectorAnimation
        my jset dx $dx
        my jset dy $dy
    }
    

    method paintXY {graphics x y} {
        my [jsupermethod [self class] paintXY] $graphics [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
    }
}
jregisterclass {org.allbinary.animation.AdjustedVectorAnimation} ::AdjustedVectorAnimation

namespace eval ::AdjustedVectorAnimation {
}


