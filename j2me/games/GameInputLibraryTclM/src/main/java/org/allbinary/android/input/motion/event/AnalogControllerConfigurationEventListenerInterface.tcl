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

if {[info object isa class ::AnalogControllerConfigurationEventListenerInterface]} {
    oo::define ::AnalogControllerConfigurationEventListenerInterface superclass ::JObject
} else {
oo::class create ::AnalogControllerConfigurationEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::AnalogControllerConfigurationEventListenerInterface {
    method initDefaults_AnalogControllerConfigurationEventListenerInterface {} {
    }
    method initFields_AnalogControllerConfigurationEventListenerInterface {} {
        return
    }
    

    method onAnalogControllerConfigurationEvent {analogControllerConfigurationEvent} {
        ::error [jexception AbstractMethodError onAnalogControllerConfigurationEvent]
    }
}
jregisterclass {org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventListenerInterface} ::AnalogControllerConfigurationEventListenerInterface {::EventListenerInterface}

namespace eval ::AnalogControllerConfigurationEventListenerInterface {
}


