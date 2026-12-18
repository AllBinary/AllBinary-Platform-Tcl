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

if {[info object isa class ::SimpleGravityVelocityMovement]} {
    oo::define ::SimpleGravityVelocityMovement superclass ::BasicConstantVelocityMovement
} else {
oo::class create ::SimpleGravityVelocityMovement {
    superclass ::BasicConstantVelocityMovement
}
}

oo::define ::SimpleGravityVelocityMovement {
    method initDefaults_SimpleGravityVelocityMovement {} {
        my variable gravityUtil
        set gravityUtil {}
    }
    method initFields_SimpleGravityVelocityMovement {} {
        my jset gravityUtil [::GravityUtil::getInstance]
        return
    }
    
    constructor {speedBasicDecimal} {
        my initDefaults_SimpleGravityVelocityMovement
        next $speedBasicDecimal [::VelocityProperties new [jint [$speedBasicDecimal getUnscaled]] [jint [$speedBasicDecimal getUnscaled]]]
        my initFields_SimpleGravityVelocityMovement
    }
    
    method process {args} {
        if {[llength $args] == 1} {
            lassign $args layer
        my variable gravityUtil
        $gravityUtil process [my getVelocityProperties] [$gravityUtil jget GAME_GRAVITY_VELOCITY]
        my [jsupermethod [self class] process] $layer
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.physics.movement.SimpleGravityVelocityMovement} ::SimpleGravityVelocityMovement

namespace eval ::SimpleGravityVelocityMovement {
}


