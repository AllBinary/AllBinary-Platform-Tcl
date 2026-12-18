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
        my variable accumulatedX accumulatedY accumulatedZ factorValue
        set accumulatedX 0
        set accumulatedY 0
        set accumulatedZ 0
        set factorValue 0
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
        my variable accumulatedX accumulatedY accumulatedZ factorValue
        set mathUtil [::MathUtil::getInstance]
        set velocityProperties [my getVelocityProperties]
        my jset accumulatedX [jint [jlong [expr {$accumulatedX + [[$velocityProperties getVelocityXBasicDecimalP] getUnscaled]}]]]
        my jset accumulatedY [jint [jlong [expr {$accumulatedY + [[$velocityProperties getVelocityYBasicDecimalP] getUnscaled]}]]]
        my jset accumulatedZ [jint [jlong [expr {$accumulatedZ + [[$velocityProperties getVelocityZBasicDecimalP] getUnscaled]}]]]
        $layer moveDXYZ [jdiv $accumulatedX $factorValue] [jdiv $accumulatedY $factorValue] [jdiv $accumulatedZ $factorValue]
        if {[expr {[$mathUtil abs $accumulatedX] > $factorValue}]} {
            my jset accumulatedX 0
        }
        if {[expr {[$mathUtil abs $accumulatedY] > $factorValue}]} {
            my jset accumulatedY 0
        }
        if {[expr {[$mathUtil abs $accumulatedZ] > $factorValue}]} {
            my jset accumulatedZ 0
        }
    }
}
jregisterclass {org.allbinary.physics.movement.PreciseConstantVelocityMovement} ::PreciseConstantVelocityMovement

namespace eval ::PreciseConstantVelocityMovement {
}


