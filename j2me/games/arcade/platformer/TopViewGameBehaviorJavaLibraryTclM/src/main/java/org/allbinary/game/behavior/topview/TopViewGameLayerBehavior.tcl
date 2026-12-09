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
# package org.allbinary.game.behavior.topview
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameLayerBehavior}

if {[info object isa class ::TopViewGameLayerBehavior]} {
    oo::define ::TopViewGameLayerBehavior superclass ::GameLayerBehavior
} else {
oo::class create ::TopViewGameLayerBehavior {
    superclass ::GameLayerBehavior
}
}

oo::define ::TopViewGameLayerBehavior {
    method initDefaults_TopViewGameLayerBehavior {} {
        my jset maxGravityActionIndex 0
        my jset isJumpAction false
        my jset isJumpOver false
        my jset isFallingWithoutJumpAttempt false
        my jset gravityActionIndex 0
    }
    method initFields_TopViewGameLayerBehavior {} {
        
        my jset isJumpAction true
        my jset isJumpOver false
        my jset isFallingWithoutJumpAttempt false
        my jset gravityActionIndex 0
        return
    }
    
    constructor {maxGravityActionIndex} {
        my initDefaults_TopViewGameLayerBehavior
        next
        my initFields_TopViewGameLayerBehavior
        my jset maxGravityActionIndex $maxGravityActionIndex
    }
    

    method gravity {} {
        if {[expr {[my jget gravityActionIndex] == 0}]} {
            my jpostinc gravityActionIndex 1
            my jset isFallingWithoutJumpAttempt true
        }
    }
    

    method land {velocityProperties} {
        [$velocityProperties getVelocityYBasicDecimalP] setint 0
        my landReset
    }
    

    method landReset {} {
        my jset gravityActionIndex 0
        my jset isFallingWithoutJumpAttempt false
        my jset isJumpAction true
        my jset isJumpOver false
    }
    

    method up {velocityProperties acceleration jumpBehavior accelerationMultiplier} {
        if {[expr {![my jget isJumpOver]}]} {
            if {[expr {[my jget gravityActionIndex] < [my jget maxGravityActionIndex]}]} {
                set acceleration2 [jint [expr {[expr {-[$acceleration getForward]}] * $accelerationMultiplier}]]
                [$velocityProperties getVelocityYBasicDecimalP] addint $acceleration2
                $velocityProperties limitXYToForwardAndReverseMaxVelocity
                my jpostinc gravityActionIndex 1
            } else {
            }
        } else {
        }
        if {[my jget isJumpAction]} {
            $jumpBehavior process
            my jset isJumpAction false
        }
    }
    

    method inputFrames {velocityProperties} {
        if {[expr {[expr {[my jget gravityActionIndex] > 0}] && [expr {[[$velocityProperties getVelocityYBasicDecimalP] getUnscaled] > 0}]}]} {
            my jset isJumpOver true
        }
    }
}
jregisterclass {org.allbinary.game.behavior.topview.TopViewGameLayerBehavior} ::TopViewGameLayerBehavior

namespace eval ::TopViewGameLayerBehavior {
}


