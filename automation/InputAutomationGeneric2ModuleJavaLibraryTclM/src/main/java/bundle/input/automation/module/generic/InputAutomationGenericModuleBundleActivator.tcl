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
# package bundle.input.automation.module.generic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputAutomationModuleBundleActivator}

if {[info object isa class ::InputAutomationGenericModuleBundleActivator]} {
    oo::define ::InputAutomationGenericModuleBundleActivator superclass ::InputAutomationModuleBundleActivator
} else {
oo::class create ::InputAutomationGenericModuleBundleActivator {
    superclass ::InputAutomationModuleBundleActivator
}
}

oo::define ::InputAutomationGenericModuleBundleActivator {
    method initDefaults_InputAutomationGenericModuleBundleActivator {} {
    }
    method initFields_InputAutomationGenericModuleBundleActivator {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method init {} {
        set inputAutomationGenericModuleServiceFactory [::InputAutomationGenericModuleServiceFactory::getInstance]
        my setInputAutomationModuleInterface [$inputAutomationGenericModuleServiceFactory getInputAutomationModuleInterfaceArray]
        my setServiceFactory $inputAutomationGenericModuleServiceFactory
    }
}
jregisterclass {bundle.input.automation.module.generic.InputAutomationGenericModuleBundleActivator} ::InputAutomationGenericModuleBundleActivator

namespace eval ::InputAutomationGenericModuleBundleActivator {
}


