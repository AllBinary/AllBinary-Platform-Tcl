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

if {[info object isa class ::SensorGameUpdateProcessor]} {
    oo::define ::SensorGameUpdateProcessor superclass ::JObject
} else {
oo::class create ::SensorGameUpdateProcessor {
    superclass ::JObject
}
}

oo::define ::SensorGameUpdateProcessor {
    method initDefaults_SensorGameUpdateProcessor {} {
        my jset inputSensor {}
    }
    method initFields_SensorGameUpdateProcessor {} {
        
        return
    }

    constructor {} {
        my initDefaults_SensorGameUpdateProcessor
        next
        my initFields_SensorGameUpdateProcessor
    }
    

    method setInputSensor {inputSensor} {
        my jset inputSensor $inputSensor
    }
    

    method getInputSensor {} {
        return [my jget inputSensor]
    }
    

    method process {anyType} {
    }
    

    method sendNotifications {anyType} {
    }
    

    method isAnySensor {} {
        if {[expr {[my jget inputSensor] eq [::NoAllBinarySensor::getInstance]}]} {
            return false
        } else {
            return true
        }
    }
    

    method setNoSensors {} {
        [::GyroSensorFactory::getInstance] setCompleteMotionGestureInputEventListener [::NoCompleteMotionGestureInputEventListener::getInstance]
        [::AccelerometerSensorFactory::getInstance] setCompleteMotionGestureInputEventListener [::NoCompleteMotionGestureInputEventListener::getInstance]
        my setInputSensor [::NoAllBinarySensor::getInstance]
    }
}
jregisterclass {org.allbinary.input.gyro.SensorGameUpdateProcessor} ::SensorGameUpdateProcessor

namespace eval ::SensorGameUpdateProcessor {
}


