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
# package org.allbinary.input.gyro
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SensorGameUpdateProcessor}

if {[info object isa class ::SingleSensorGameUpdateProcessor]} {
    oo::define ::SingleSensorGameUpdateProcessor superclass ::SensorGameUpdateProcessor
} else {
oo::class create ::SingleSensorGameUpdateProcessor {
    superclass ::SensorGameUpdateProcessor
}
}

oo::define ::SingleSensorGameUpdateProcessor {
    method initDefaults_SingleSensorGameUpdateProcessor {} {
        my variable accelerometerSensorUpdateProcessor gyroSensorUpdateProcessor
        set accelerometerSensorUpdateProcessor {}
        set gyroSensorUpdateProcessor {}
    }
    method initFields_SingleSensorGameUpdateProcessor {} {
        my jset accelerometerSensorUpdateProcessor [::AccelerometerSensorUpdateProcessor new]
        my jset gyroSensorUpdateProcessor [::GyroSensorUpdateProcessor new]
        return
    }

    constructor {} {
        my initDefaults_SingleSensorGameUpdateProcessor
        next
        my initFields_SingleSensorGameUpdateProcessor
    }
    
    method process {args} {
        if {[llength $args] == 1} {
            lassign $args anyType
        my setNoSensors
            return
        }
        return [next {*}$args]
    }
    

    method sendNotifications {anyType} {
    }
}
jregisterclass {org.allbinary.input.gyro.SingleSensorGameUpdateProcessor} ::SingleSensorGameUpdateProcessor

namespace eval ::SingleSensorGameUpdateProcessor {
}


