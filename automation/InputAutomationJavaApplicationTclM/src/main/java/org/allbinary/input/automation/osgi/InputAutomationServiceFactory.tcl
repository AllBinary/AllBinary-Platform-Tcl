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
# package org.allbinary.input.automation.osgi

if {[info object isa class ::InputAutomationServiceFactory]} {
    oo::define ::InputAutomationServiceFactory superclass ::JObject
} else {
oo::class create ::InputAutomationServiceFactory {
    superclass ::JObject
}
}

oo::define ::InputAutomationServiceFactory {
    method initDefaults_InputAutomationServiceFactory {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_InputAutomationServiceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationServiceFactory
        next
        my initFields_InputAutomationServiceFactory
    }
    
    

    method getService {bundle registration} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "getService"
        return [::InputAutomationJFrame::getInstance]
    }
    

    method ungetService {bundle registration service} {
    }
}
jregisterclass {org.allbinary.input.automation.osgi.InputAutomationServiceFactory} ::InputAutomationServiceFactory {::ServiceFactory}

namespace eval ::InputAutomationServiceFactory {
    variable inputAutomationServiceFactoryValue {}
    variable inputAutomationServiceFactorySet 0
    proc staticGet_inputAutomationServiceFactory {} {
        variable inputAutomationServiceFactoryValue
        variable inputAutomationServiceFactorySet
        if {!$inputAutomationServiceFactorySet} {
            set inputAutomationServiceFactorySet 1
            set inputAutomationServiceFactoryValue [::InputAutomationServiceFactory new]
        }
        return $inputAutomationServiceFactoryValue
    }
    proc staticSet_inputAutomationServiceFactory {value} {
        variable inputAutomationServiceFactoryValue
        variable inputAutomationServiceFactorySet
        set inputAutomationServiceFactorySet 1
        set inputAutomationServiceFactoryValue $value
    }
    proc getInstance {} {
        return [::InputAutomationServiceFactory::staticGet_inputAutomationServiceFactory]
    }
}


