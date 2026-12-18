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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Movement}

if {[info object isa class ::BasicConstantVelocityMovement]} {
    oo::define ::BasicConstantVelocityMovement superclass ::Movement
} else {
oo::class create ::BasicConstantVelocityMovement {
    superclass ::Movement
}
}

oo::define ::BasicConstantVelocityMovement {
    method initDefaults_BasicConstantVelocityMovement {} {
        my variable velocityProperties speedBasicDecimal axisMathVectorUtil
        set velocityProperties {}
        set speedBasicDecimal {}
        set axisMathVectorUtil {}
    }
    method initFields_BasicConstantVelocityMovement {} {
        
        my jset speedBasicDecimal [::BasicDecimal::staticGet_ZERO_BIGDECIMAL]
        my jset axisMathVectorUtil [::AxisMathVectorUtil::getInstance]
        return
    }
    
    constructor {basicDecimal velocityProperties} {
        my initDefaults_BasicConstantVelocityMovement
        next
        my initFields_BasicConstantVelocityMovement
        my setSpeedBasicDecimal $basicDecimal
        my jset velocityProperties $velocityProperties
    }
    
    method init {args} {
        if {[llength $args] == 3} {
            lassign $args speedBasicDecimal angle otherAngle
        my jset speedBasicDecimal $speedBasicDecimal
        set angleFactory [::AngleFactory::getInstance]
        [my jget velocityProperties] setVelocityWithBigDecimal $speedBasicDecimal [$angleFactory getAt $angle] [$angleFactory getAt $otherAngle]
            return
        }
        return [next {*}$args]
    }
    

    method moveOutsideRadius {layer radius angle otherAngle} {
        my variable axisMathVectorUtil
        set scaleFactorValue [[my jget speedBasicDecimal] getScaledFactorValue]
        set xVector [jint [jdiv [$axisMathVectorUtil calculateX $radius $angle] $scaleFactorValue]]
        set yVector [jint [jdiv [$axisMathVectorUtil calculateY $radius $angle] $scaleFactorValue]]
        set zVector [jint [jdiv [$axisMathVectorUtil calculateZ $radius $otherAngle] $scaleFactorValue]]
        $layer moveDXYZ $xVector $yVector $zVector
    }
    

    method process {layer} {
        my variable velocityProperties
        $layer moveDXYZ [[$velocityProperties getVelocityXBasicDecimalP] getScaled] [[$velocityProperties getVelocityYBasicDecimalP] getScaled] [[$velocityProperties getVelocityZBasicDecimalP] getScaled]
    }
    

    method toString {} {
        return [jstr [my jget velocityProperties]]
    }
    

    method stop {} {
        [my jget velocityProperties] zero
    }
    

    method getVelocityProperties {} {
        return [my jget velocityProperties]
    }
    

    method setVelocityProperties {velocityProperties} {
        my jset velocityProperties $velocityProperties
    }
    

    method setSpeedBasicDecimal {speedBasicDecimal} {
        my jset speedBasicDecimal $speedBasicDecimal
    }
    

    method getSpeedBasicDecimal {} {
        return [my jget speedBasicDecimal]
    }
}
jregisterclass {org.allbinary.physics.movement.BasicConstantVelocityMovement} ::BasicConstantVelocityMovement {::VelocityInterfaceCompositeInterface}

namespace eval ::BasicConstantVelocityMovement {
}


