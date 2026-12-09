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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryOrientationSensor}

if {[info object isa class ::NoGyroSensor]} {
    oo::define ::NoGyroSensor superclass ::AllBinaryOrientationSensor
} else {
oo::class create ::NoGyroSensor {
    superclass ::AllBinaryOrientationSensor
}
}

oo::define ::NoGyroSensor {
    method initDefaults_NoGyroSensor {} {
    }
    method initFields_NoGyroSensor {} {
        return
    }
    
    constructor {} {
        my initDefaults_NoGyroSensor
        next
        my initFields_NoGyroSensor
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method getOrientation {} {
        return [::Orientation::staticGet_NONE]
    }
    

    method onSensorChange {} {
    }
}
jregisterclass {org.allbinary.input.gyro.NoGyroSensor} ::NoGyroSensor {::AllBinarySensorListener}

namespace eval ::NoGyroSensor {
}


