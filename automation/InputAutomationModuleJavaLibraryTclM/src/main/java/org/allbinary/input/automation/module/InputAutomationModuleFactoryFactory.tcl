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
# package org.allbinary.input.automation.module

if {[info object isa class ::InputAutomationModuleFactoryFactory]} {
    oo::define ::InputAutomationModuleFactoryFactory superclass ::JObject
} else {
oo::class create ::InputAutomationModuleFactoryFactory {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleFactoryFactory {
    method initDefaults_InputAutomationModuleFactoryFactory {} {
        my variable logUtil hashMap defaultListModelHelper helpSetListenerInterface
        set logUtil {}
        set hashMap {}
        set defaultListModelHelper {}
        set helpSetListenerInterface {}
    }
    method initFields_InputAutomationModuleFactoryFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {inputAutomationModuleConfigurations helpSetListenerInterface} {
        my initDefaults_InputAutomationModuleFactoryFactory
        next
        my initFields_InputAutomationModuleFactoryFactory
        my jset helpSetListenerInterface $helpSetListenerInterface
        my jset defaultListModelHelper [::DefaultListModelHelper new]
        my jset hashMap [[::StdUtil::getInstance] createHashMap]
        set collection [[$inputAutomationModuleConfigurations getHashMap] values]
        set iterator [$collection iterator]
        set inputAutomationModuleConfiguration {}
        while {[$iterator hasNext]} {
            set inputAutomationModuleConfiguration [$iterator next]
            my add $inputAutomationModuleConfiguration
        }
        [my jget defaultListModelHelper] initDefaultModelList
        [my jget logUtil] putF [string cat [string cat [string cat [string cat "Loaded " [jstr [[my jget hashMap] size]]] "/"] [jstr [[[my jget defaultListModelHelper] getListModel] getSize]]] " Input Automation Modules"] [self] "Contructor"
    }
    

    method add {inputAutomationModuleConfiguration} {
        set inputAutomationModuleInterface [$inputAutomationModuleConfiguration getInputAutomationModuleInterface]
        [my jget hashMap] put [$inputAutomationModuleConfiguration getName] $inputAutomationModuleInterface
        [my jget defaultListModelHelper] add [$inputAutomationModuleConfiguration getName]
        set helpSet [$inputAutomationModuleInterface getHelpSet]
        if {[expr {![::JavaHelpSetNotifier::isNotified $helpSet]}]} {
            set helpSetEvent [::HelpSetEvent new [self] $helpSet [::HelpSetEvent::staticGet_HELPSET_ADDED]]
            [my jget helpSetListenerInterface] helpSetAdded $helpSetEvent
        }
    }
    

    method getListModel {} {
        return [[my jget defaultListModelHelper] getListModel]
    }
    

    method getInstance {moduleName} {
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        $logUtil putF [string cat "Getting Module: " $moduleName] [self] [$commonStrings jget GET_INSTANCE]
        set inputAutomationModuleFactoryInterface [[my jget hashMap] get $moduleName]
        if {[expr {$inputAutomationModuleFactoryInterface eq {}}]} {
            $logUtil putF [string cat [string cat "Module: " $moduleName] " was null"] [self] [$commonStrings jget GET_INSTANCE]
        }
        return $inputAutomationModuleFactoryInterface
    }
}
jregisterclass {org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory} ::InputAutomationModuleFactoryFactory

namespace eval ::InputAutomationModuleFactoryFactory {
}


