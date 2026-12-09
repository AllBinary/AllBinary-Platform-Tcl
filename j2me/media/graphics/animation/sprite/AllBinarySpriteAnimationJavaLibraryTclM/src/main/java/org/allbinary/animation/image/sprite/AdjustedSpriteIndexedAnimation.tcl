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
# package org.allbinary.animation.image.sprite
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SpriteIndexedAnimation}

if {[info object isa class ::AdjustedSpriteIndexedAnimation]} {
    oo::define ::AdjustedSpriteIndexedAnimation superclass ::SpriteIndexedAnimation
} else {
oo::class create ::AdjustedSpriteIndexedAnimation {
    superclass ::SpriteIndexedAnimation
}
}

oo::define ::AdjustedSpriteIndexedAnimation {
    method initDefaults_AdjustedSpriteIndexedAnimation {} {
        my jset dx 0
        my jset dy 0
    }
    method initFields_AdjustedSpriteIndexedAnimation {} {
        
        
        return
    }
    
    constructor {sprite image basicColorArray dx dy animationBehavior} {
        my initDefaults_AdjustedSpriteIndexedAnimation
        next $sprite $image $basicColorArray $animationBehavior
        my initFields_AdjustedSpriteIndexedAnimation
        my jset dx $dx
        my jset dy $dy
    }
    

    method paintFrame {graphics frame x y} {
        my setFrame $frame
        [my jget sprite] setPosition [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
        my [jsupermethod [self class] paint] $graphics
    }
    

    method paintXY {g x y} {
        [my jget sprite] setPosition [jint [expr {$x + [my jget dx]}]] [jint [expr {$y + [my jget dy]}]]
        my [jsupermethod [self class] paint] $g
    }
    

    method paint {g} {
        [my jget sprite] setPosition [my jget dx] [my jget dy]
        my [jsupermethod [self class] paint] $g
    }
}
jregisterclass {org.allbinary.animation.image.sprite.AdjustedSpriteIndexedAnimation} ::AdjustedSpriteIndexedAnimation

namespace eval ::AdjustedSpriteIndexedAnimation {
}


