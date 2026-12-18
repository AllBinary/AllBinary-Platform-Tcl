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
# package org.allbinary.input.automation.module.osgi

if {[info object isa class ::InputAutomationModuleServiceFactory]} {
    oo::define ::InputAutomationModuleServiceFactory superclass ::JObject
} else {
oo::class create ::InputAutomationModuleServiceFactory {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleServiceFactory {
    method initDefaults_InputAutomationModuleServiceFactory {} {
        my variable logUtil commonStrings inputAutomationModuleInterfaceArray
        set logUtil {}
        set commonStrings {}
        set inputAutomationModuleInterfaceArray {}
    }
    method initFields_InputAutomationModuleServiceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationModuleServiceFactory
        next
        my initFields_InputAutomationModuleServiceFactory
    }
    

    method getService {bundle registration} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "getService"
        return [::InputAutomationModuleService new [my getInputAutomationModuleInterfaceArray]]
    }
    

    method ungetService {bundle registration service} {
    }
    

    method getInputAutomationModuleInterfaceArray {} {
        return [my jget inputAutomationModuleInterfaceArray]
    }
    

    method setInputAutomationModuleInterfaceArray {inputAutomationModuleInterfaceArray} {
        my jset inputAutomationModuleInterfaceArray $inputAutomationModuleInterfaceArray
    }
}
jregisterclass {org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory} ::InputAutomationModuleServiceFactory {::ServiceFactory}

namespace eval ::InputAutomationModuleServiceFactory {
}


