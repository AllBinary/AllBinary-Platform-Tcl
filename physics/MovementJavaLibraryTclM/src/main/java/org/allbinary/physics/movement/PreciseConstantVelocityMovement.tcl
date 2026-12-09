# Generated Code Do Not Modify
# package org.allbinary.physics.movement
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicConstantVelocityMovement}

if {[info object isa class ::PreciseConstantVelocityMovement]} {
    oo::define ::PreciseConstantVelocityMovement superclass ::BasicConstantVelocityMovement
} else {
oo::class create ::PreciseConstantVelocityMovement {
    superclass ::BasicConstantVelocityMovement
}
}

oo::define ::PreciseConstantVelocityMovement {
    method initDefaults_PreciseConstantVelocityMovement {} {
        my jset accumulatedX 0
        my jset accumulatedY 0
        my jset accumulatedZ 0
        my jset factorValue 0
    }
    method initFields_PreciseConstantVelocityMovement {} {
        
        
        
        my jset factorValue [[::ScaleFactorFactory::getInstance] jget DEFAULT_SCALE_VALUE]
        return
    }
    
    constructor {basicDecimal velocityProperties} {
        my initDefaults_PreciseConstantVelocityMovement
        next $basicDecimal $velocityProperties
        my initFields_PreciseConstantVelocityMovement
    }
    
    method init {args} {
        if {[llength $args] == 3} {
            lassign $args speedBasicDecimal angle otherAngle
            return
        }
        return [next {*}$args]
    }
    

    method process {layer} {
        set mathUtil [::MathUtil::getInstance]
        set velocityProperties [my getVelocityProperties]
        my jset accumulatedX [jint [jlong [expr {[my jget accumulatedX] + [[$velocityProperties getVelocityXBasicDecimalP] getUnscaled]}]]]
        my jset accumulatedY [jint [jlong [expr {[my jget accumulatedY] + [[$velocityProperties getVelocityYBasicDecimalP] getUnscaled]}]]]
        my jset accumulatedZ [jint [jlong [expr {[my jget accumulatedZ] + [[$velocityProperties getVelocityZBasicDecimalP] getUnscaled]}]]]
        $layer moveDXYZ [jdiv [my jget accumulatedX] [my jget factorValue]] [jdiv [my jget accumulatedY] [my jget factorValue]] [jdiv [my jget accumulatedZ] [my jget factorValue]]
        if {[expr {[$mathUtil abs [my jget accumulatedX]] > [my jget factorValue]}]} {
            my jset accumulatedX 0
        }
        if {[expr {[$mathUtil abs [my jget accumulatedY]] > [my jget factorValue]}]} {
            my jset accumulatedY 0
        }
        if {[expr {[$mathUtil abs [my jget accumulatedZ]] > [my jget factorValue]}]} {
            my jset accumulatedZ 0
        }
    }
}
jregisterclass {org.allbinary.physics.movement.PreciseConstantVelocityMovement} ::PreciseConstantVelocityMovement

namespace eval ::PreciseConstantVelocityMovement {
}


