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
# package org.allbinary.input.automation.module.generic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputAutomationModuleServiceFactory}

if {[info object isa class ::InputAutomationGenericModuleServiceFactory]} {
    oo::define ::InputAutomationGenericModuleServiceFactory superclass ::InputAutomationModuleServiceFactory
} else {
oo::class create ::InputAutomationGenericModuleServiceFactory {
    superclass ::InputAutomationModuleServiceFactory
}
}

oo::define ::InputAutomationGenericModuleServiceFactory {
    method initDefaults_InputAutomationGenericModuleServiceFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InputAutomationGenericModuleServiceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationGenericModuleServiceFactory
        next
        my initFields_InputAutomationGenericModuleServiceFactory
        try {
            set inputAutomationModuleInterfaceArray [jarray 1 {} {ClassOrInterfaceType}]
            $inputAutomationModuleInterfaceArray set 0 [::GenericModuleFactory new]
            my setInputAutomationModuleInterfaceArray $inputAutomationModuleInterfaceArray
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
        }
    }
    
}
jregisterclass {org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory} ::InputAutomationGenericModuleServiceFactory

namespace eval ::InputAutomationGenericModuleServiceFactory {
    variable inputAutomationGenericModuleServiceFactoryValue {}
    variable inputAutomationGenericModuleServiceFactorySet 0
    proc staticGet_inputAutomationGenericModuleServiceFactory {} {
        variable inputAutomationGenericModuleServiceFactoryValue
        variable inputAutomationGenericModuleServiceFactorySet
        if {!$inputAutomationGenericModuleServiceFactorySet} {
            set inputAutomationGenericModuleServiceFactorySet 1
            set inputAutomationGenericModuleServiceFactoryValue [::InputAutomationGenericModuleServiceFactory new]
        }
        return $inputAutomationGenericModuleServiceFactoryValue
    }
    proc staticSet_inputAutomationGenericModuleServiceFactory {value} {
        variable inputAutomationGenericModuleServiceFactoryValue
        variable inputAutomationGenericModuleServiceFactorySet
        set inputAutomationGenericModuleServiceFactorySet 1
        set inputAutomationGenericModuleServiceFactoryValue $value
    }
    proc getInstance {} {
        return [::InputAutomationGenericModuleServiceFactory::staticGet_inputAutomationGenericModuleServiceFactory]
    }
}


