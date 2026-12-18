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

if {[info object isa class ::CustomGravityConstantVelocityMovement]} {
    oo::define ::CustomGravityConstantVelocityMovement superclass ::BasicConstantVelocityMovement
} else {
oo::class create ::CustomGravityConstantVelocityMovement {
    superclass ::BasicConstantVelocityMovement
}
}

oo::define ::CustomGravityConstantVelocityMovement {
    method initDefaults_CustomGravityConstantVelocityMovement {} {
        my variable customGravity gravityUtil
        set customGravity 0
        set gravityUtil {}
    }
    method initFields_CustomGravityConstantVelocityMovement {} {
        
        my jset gravityUtil [::GravityUtil::getInstance]
        return
    }
    
    constructor {speedBasicDecimal customGravity} {
        my initDefaults_CustomGravityConstantVelocityMovement
        next $speedBasicDecimal [::VelocityProperties new [jint [$speedBasicDecimal getUnscaled]] [jint [$speedBasicDecimal getUnscaled]]]
        my initFields_CustomGravityConstantVelocityMovement
        my jset customGravity $customGravity
    }
    
    method process {args} {
        if {[llength $args] == 1} {
            lassign $args layer
        my [jsupermethod [self class] process] $layer
        [my jget gravityUtil] process [my getVelocityProperties] [my jget customGravity]
        set velocityProperties [my getVelocityProperties]
        $velocityProperties limitMaxYForwardVelocity
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.physics.movement.CustomGravityConstantVelocityMovement} ::CustomGravityConstantVelocityMovement

namespace eval ::CustomGravityConstantVelocityMovement {
}


