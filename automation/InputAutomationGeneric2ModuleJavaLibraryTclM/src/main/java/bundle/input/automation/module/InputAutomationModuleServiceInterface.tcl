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

if {[info object isa class ::InputAutomationModuleServiceInterface]} {
    oo::define ::InputAutomationModuleServiceInterface superclass ::JObject
} else {
oo::class create ::InputAutomationModuleServiceInterface {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleServiceInterface {
    method initDefaults_InputAutomationModuleServiceInterface {} {
    }
    method initFields_InputAutomationModuleServiceInterface {} {
        return
    }
    

    method getInputAutomationModuleInterfaceArray {} {
        ::error [jexception AbstractMethodError getInputAutomationModuleInterfaceArray]
    }
}
jregisterclass {bundle.input.automation.module.InputAutomationModuleServiceInterface} ::InputAutomationModuleServiceInterface {::OSGIServiceInterface}

namespace eval ::InputAutomationModuleServiceInterface {
}


