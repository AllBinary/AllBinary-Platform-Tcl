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
# package bundle.input.automation.module

if {[info object isa class ::InputAutomationModuleService]} {
    oo::define ::InputAutomationModuleService superclass ::JObject
} else {
oo::class create ::InputAutomationModuleService {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleService {
    method initDefaults_InputAutomationModuleService {} {
        my variable inputAutomationModuleInterfaceArray
        set inputAutomationModuleInterfaceArray {}
    }
    method initFields_InputAutomationModuleService {} {
        
        return
    }
    
    constructor {inputAutomationModuleInterfaceArray} {
        my initDefaults_InputAutomationModuleService
        next
        my setInputAutomationModuleInterfaceArray $inputAutomationModuleInterfaceArray
    }
    

    method getInputAutomationModuleInterfaceArray {} {
        return [my jget inputAutomationModuleInterfaceArray]
    }
    

    method setInputAutomationModuleInterfaceArray {inputAutomationModuleInterfaceArray} {
        my jset inputAutomationModuleInterfaceArray $inputAutomationModuleInterfaceArray
    }
}
jregisterclass {bundle.input.automation.module.InputAutomationModuleService} ::InputAutomationModuleService {::InputAutomationModuleServiceInterface}

namespace eval ::InputAutomationModuleService {
}


