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

if {[info object isa class ::ConstantVelocityNotifyViewChangeMovement]} {
    oo::define ::ConstantVelocityNotifyViewChangeMovement superclass ::Movement
} else {
oo::class create ::ConstantVelocityNotifyViewChangeMovement {
    superclass ::Movement
}
}

oo::define ::ConstantVelocityNotifyViewChangeMovement {
    method initDefaults_ConstantVelocityNotifyViewChangeMovement {} {
        my variable basicVelocityProperties speedBasicDecimal axisMathVectorUtil
        set basicVelocityProperties {}
        set speedBasicDecimal {}
        set axisMathVectorUtil {}
    }
    method initFields_ConstantVelocityNotifyViewChangeMovement {} {
        
        
        my jset axisMathVectorUtil [::AxisMathVectorUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_ConstantVelocityNotifyViewChangeMovement
        next
        my initFields_ConstantVelocityNotifyViewChangeMovement
        my jset speedBasicDecimal [::BasicDecimal::staticGet_ZERO_BIGDECIMAL]
        my jset basicVelocityProperties [::BasicVelocityProperties new]
    }
    
    method init {args} {
        if {[llength $args] == 3} {
            lassign $args speedBasicDecimal angle otherAngle
        my jset speedBasicDecimal $speedBasicDecimal
        set angleFactory [::AngleFactory::getInstance]
        [my jget basicVelocityProperties] setVelocityWithBigDecimal $speedBasicDecimal [$angleFactory getAt $angle] [$angleFactory getAt $otherAngle]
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
        my variable basicVelocityProperties
        set x [[$basicVelocityProperties getVelocityXBasicDecimalP] getScaled]
        set y [[$basicVelocityProperties getVelocityYBasicDecimalP] getScaled]
        set z [[$basicVelocityProperties getVelocityZBasicDecimalP] getScaled]
        $layer moveDXYZ $x $y $z
        if {[expr {[expr {[expr {$x != 0}] || [expr {$y != 0}]}] || [expr {$z != 0}]}]} {
            $layer onViewPositionChangeEvent
        }
    }
    

    method stop {} {
        [my jget basicVelocityProperties] zero
    }
}
jregisterclass {org.allbinary.physics.movement.ConstantVelocityNotifyViewChangeMovement} ::ConstantVelocityNotifyViewChangeMovement

namespace eval ::ConstantVelocityNotifyViewChangeMovement {
}


