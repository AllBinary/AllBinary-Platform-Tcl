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
# package org.allbinary.input.accelerometer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryOrientationSensor}

if {[info object isa class ::NoAccelerometerSensor]} {
    oo::define ::NoAccelerometerSensor superclass ::AllBinaryOrientationSensor
} else {
oo::class create ::NoAccelerometerSensor {
    superclass ::AllBinaryOrientationSensor
}
}

oo::define ::NoAccelerometerSensor {
    method initDefaults_NoAccelerometerSensor {} {
    }
    method initFields_NoAccelerometerSensor {} {
        return
    }
    
    constructor {} {
        my initDefaults_NoAccelerometerSensor
        next
        my initFields_NoAccelerometerSensor
    }
    

    method getOrientation {} {
        return [::Orientation::staticGet_NONE]
    }
    

    method onSensorChange {} {
    }
}
jregisterclass {org.allbinary.input.accelerometer.NoAccelerometerSensor} ::NoAccelerometerSensor

namespace eval ::NoAccelerometerSensor {
}


