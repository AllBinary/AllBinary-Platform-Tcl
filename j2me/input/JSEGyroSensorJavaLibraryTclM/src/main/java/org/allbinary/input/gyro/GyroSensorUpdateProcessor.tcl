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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor}

if {[info object isa class ::GyroSensorUpdateProcessor]} {
    oo::define ::GyroSensorUpdateProcessor superclass ::Processor
} else {
oo::class create ::GyroSensorUpdateProcessor {
    superclass ::Processor
}
}

oo::define ::GyroSensorUpdateProcessor {
    method initDefaults_GyroSensorUpdateProcessor {} {
    }
    method initFields_GyroSensorUpdateProcessor {} {
        return
    }

    constructor {} {
        my initDefaults_GyroSensorUpdateProcessor
        next
        my initFields_GyroSensorUpdateProcessor
    }
    

    method process {} {
    }
}
jregisterclass {org.allbinary.input.gyro.GyroSensorUpdateProcessor} ::GyroSensorUpdateProcessor

namespace eval ::GyroSensorUpdateProcessor {
}


