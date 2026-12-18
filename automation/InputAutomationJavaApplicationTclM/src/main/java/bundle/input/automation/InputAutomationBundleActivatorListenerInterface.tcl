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
# package bundle.input.automation

if {[info object isa class ::InputAutomationBundleActivatorListenerInterface]} {
    oo::define ::InputAutomationBundleActivatorListenerInterface superclass ::JObject
} else {
oo::class create ::InputAutomationBundleActivatorListenerInterface {
    superclass ::JObject
}
}

oo::define ::InputAutomationBundleActivatorListenerInterface {
    method initDefaults_InputAutomationBundleActivatorListenerInterface {} {
    }
    method initFields_InputAutomationBundleActivatorListenerInterface {} {
        return
    }
    

    method registerAsService {} {
        ::error [jexception AbstractMethodError registerAsService]
    }
    

    method useServices {} {
        ::error [jexception AbstractMethodError useServices]
    }
}
jregisterclass {bundle.input.automation.InputAutomationBundleActivatorListenerInterface} ::InputAutomationBundleActivatorListenerInterface

namespace eval ::InputAutomationBundleActivatorListenerInterface {
}


