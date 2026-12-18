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
# package org.allbinary.input.automation.configuration

if {[info object isa class ::InputAutomationConfigurationModuleChangeEvent]} {
    oo::define ::InputAutomationConfigurationModuleChangeEvent superclass ::JObject
} else {
oo::class create ::InputAutomationConfigurationModuleChangeEvent {
    superclass ::JObject
}
}

oo::define ::InputAutomationConfigurationModuleChangeEvent {
    method initDefaults_InputAutomationConfigurationModuleChangeEvent {} {
        my variable inputAutomationModuleConfiguration
        set inputAutomationModuleConfiguration {}
    }
    method initFields_InputAutomationConfigurationModuleChangeEvent {} {
        
        return
    }
    
    constructor {inputAutomationModuleConfiguration} {
        my initDefaults_InputAutomationConfigurationModuleChangeEvent
        next
        my setInputAutomationModuleConfiguration $inputAutomationModuleConfiguration
    }
    

    method getInputAutomationModuleConfiguration {} {
        return [my jget inputAutomationModuleConfiguration]
    }
    

    method setInputAutomationModuleConfiguration {inputAutomationModuleConfiguration} {
        my jset inputAutomationModuleConfiguration $inputAutomationModuleConfiguration
    }
}
jregisterclass {org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent} ::InputAutomationConfigurationModuleChangeEvent

namespace eval ::InputAutomationConfigurationModuleChangeEvent {
}


