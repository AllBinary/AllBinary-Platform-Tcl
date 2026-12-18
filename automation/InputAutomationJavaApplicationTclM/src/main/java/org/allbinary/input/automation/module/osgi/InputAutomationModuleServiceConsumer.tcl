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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputAutomationServiceConsumer}

if {[info object isa class ::InputAutomationModuleServiceConsumer]} {
    oo::define ::InputAutomationModuleServiceConsumer superclass ::InputAutomationServiceConsumer
} else {
oo::class create ::InputAutomationModuleServiceConsumer {
    superclass ::InputAutomationServiceConsumer
}
}

oo::define ::InputAutomationModuleServiceConsumer {
    method initDefaults_InputAutomationModuleServiceConsumer {} {
    }
    method initFields_InputAutomationModuleServiceConsumer {} {
        return
    }
    
    constructor {bundleContext} {
        next [{::InputAutomationModuleServiceInterface} getName] $bundleContext [::InputAutomationModuleOSGIServiceVisitor new]
    }
}
jregisterclass {org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer} ::InputAutomationModuleServiceConsumer

namespace eval ::InputAutomationModuleServiceConsumer {
}


