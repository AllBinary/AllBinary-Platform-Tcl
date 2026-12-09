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
# package org.allbinary.android.input.motion.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::AnalogControllerConfigurationEvent]} {
    oo::define ::AnalogControllerConfigurationEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::AnalogControllerConfigurationEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::AnalogControllerConfigurationEvent {
    method initDefaults_AnalogControllerConfigurationEvent {} {
    }
    method initFields_AnalogControllerConfigurationEvent {} {
        return
    }
    
    constructor {anyType} {
        my initDefaults_AnalogControllerConfigurationEvent
        next $anyType
        my initFields_AnalogControllerConfigurationEvent
    }
}
jregisterclass {org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent} ::AnalogControllerConfigurationEvent

namespace eval ::AnalogControllerConfigurationEvent {
}


