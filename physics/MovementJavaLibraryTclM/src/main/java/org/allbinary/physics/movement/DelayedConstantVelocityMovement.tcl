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

if {[info object isa class ::DelayedConstantVelocityMovement]} {
    oo::define ::DelayedConstantVelocityMovement superclass ::BasicConstantVelocityMovement
} else {
oo::class create ::DelayedConstantVelocityMovement {
    superclass ::BasicConstantVelocityMovement
}
}

oo::define ::DelayedConstantVelocityMovement {
    method initDefaults_DelayedConstantVelocityMovement {} {
        my variable timeDelayHelper
        set timeDelayHelper {}
    }
    method initFields_DelayedConstantVelocityMovement {} {
        my jset timeDelayHelper [::TimeDelayHelper new 60]
        return
    }
    
    constructor {basicDecimal velocityProperties} {
        my initDefaults_DelayedConstantVelocityMovement
        next $basicDecimal $velocityProperties
        my initFields_DelayedConstantVelocityMovement
    }
    
    method init {args} {
        if {[llength $args] == 3} {
            lassign $args speedBasicDecimal angle otherAngle
            return
        }
        return [next {*}$args]
    }
    

    method process {layer} {
        if {[[my jget timeDelayHelper] isTime [[::GameTickTimeDelayHelperFactory::getInstance] jget startTime]]} {
            my [jsupermethod [self class] process] $layer
        }
    }
}
jregisterclass {org.allbinary.physics.movement.DelayedConstantVelocityMovement} ::DelayedConstantVelocityMovement

namespace eval ::DelayedConstantVelocityMovement {
}


