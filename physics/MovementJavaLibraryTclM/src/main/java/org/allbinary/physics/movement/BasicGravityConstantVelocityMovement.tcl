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

if {[info object isa class ::BasicGravityConstantVelocityMovement]} {
    oo::define ::BasicGravityConstantVelocityMovement superclass ::BasicConstantVelocityMovement
} else {
oo::class create ::BasicGravityConstantVelocityMovement {
    superclass ::BasicConstantVelocityMovement
}
}

oo::define ::BasicGravityConstantVelocityMovement {
    method initDefaults_BasicGravityConstantVelocityMovement {} {
        my variable gravityUtil
        set gravityUtil {}
    }
    method initFields_BasicGravityConstantVelocityMovement {} {
        my jset gravityUtil [::GravityUtil::getInstance]
        return
    }
    
    constructor {speedBasicDecimal} {
        my initDefaults_BasicGravityConstantVelocityMovement
        next $speedBasicDecimal [::VelocityProperties new [jint [$speedBasicDecimal getUnscaled]] [jint [$speedBasicDecimal getUnscaled]]]
        my initFields_BasicGravityConstantVelocityMovement
    }
    
    method process {args} {
        if {[llength $args] == 1} {
            lassign $args layer
        my variable gravityUtil
        my [jsupermethod [self class] process] $layer
        $gravityUtil process [my getVelocityProperties] [$gravityUtil jget GAME_GRAVITY_VELOCITY]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.physics.movement.BasicGravityConstantVelocityMovement} ::BasicGravityConstantVelocityMovement

namespace eval ::BasicGravityConstantVelocityMovement {
}


