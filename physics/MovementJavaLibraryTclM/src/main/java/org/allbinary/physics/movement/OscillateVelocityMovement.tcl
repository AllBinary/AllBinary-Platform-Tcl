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
# package org.allbinary.physics.movement
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicConstantVelocityMovement}

if {[info object isa class ::OscillateVelocityMovement]} {
    oo::define ::OscillateVelocityMovement superclass ::BasicConstantVelocityMovement
} else {
oo::class create ::OscillateVelocityMovement {
    superclass ::BasicConstantVelocityMovement
}
}

oo::define ::OscillateVelocityMovement {
    method initDefaults_OscillateVelocityMovement {} {
        my jset oscillateMin 0
        my jset oscillateMax 0
        my jset oscillate 0
        my jset oscillatePositive false
    }
    method initFields_OscillateVelocityMovement {} {
        
        
        
        
        return
    }
    
    constructor {speedBasicDecimal oscillateMin oscillateMax} {
        my initDefaults_OscillateVelocityMovement
        next $speedBasicDecimal [::VelocityProperties new [jint [$speedBasicDecimal getUnscaled]] [jint [$speedBasicDecimal getUnscaled]]]
        my initFields_OscillateVelocityMovement
        my jset oscillateMin $oscillateMin
        my jset oscillateMax $oscillateMax
    }
    

    method process {layer} {
        my [jsupermethod [self class] process] $layer
        if {[expr {[my jget oscillate] < [my jget oscillateMin]}]} {
            my jset oscillatePositive true
        } elseif {[expr {[my jget oscillate] > [my jget oscillateMax]}]} {
            my jset oscillatePositive false
        }
        if {[my jget oscillatePositive]} {
            my jpostinc oscillate 1
            [[my getVelocityProperties] getVelocityXBasicDecimalP] addint 2000
        } else {
            my jpostinc oscillate -1
            [[my getVelocityProperties] getVelocityXBasicDecimalP] subtractint 2000
        }
    }
}
jregisterclass {org.allbinary.physics.movement.OscillateVelocityMovement} ::OscillateVelocityMovement

namespace eval ::OscillateVelocityMovement {
}


