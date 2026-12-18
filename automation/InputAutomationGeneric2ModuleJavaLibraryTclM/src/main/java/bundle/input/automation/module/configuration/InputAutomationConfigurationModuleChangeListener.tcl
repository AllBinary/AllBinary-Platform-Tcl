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
# package bundle.input.automation.module.configuration

if {[info object isa class ::InputAutomationConfigurationModuleChangeListener]} {
    oo::define ::InputAutomationConfigurationModuleChangeListener superclass ::JObject
} else {
oo::class create ::InputAutomationConfigurationModuleChangeListener {
    superclass ::JObject
}
}

oo::define ::InputAutomationConfigurationModuleChangeListener {
    method initDefaults_InputAutomationConfigurationModuleChangeListener {} {
    }
    method initFields_InputAutomationConfigurationModuleChangeListener {} {
        return
    }
    

    method onAdd {inputAutomationConfigurationChangeEvent} {
        ::error [jexception AbstractMethodError onAdd]
    }
    

    method onRemove {inputAutomationConfigurationChangeEvent} {
        ::error [jexception AbstractMethodError onRemove]
    }
}
jregisterclass {bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener} ::InputAutomationConfigurationModuleChangeListener

namespace eval ::InputAutomationConfigurationModuleChangeListener {
}


