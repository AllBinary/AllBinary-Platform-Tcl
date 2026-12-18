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

if {[info object isa class ::InputAutomationModuleFactoryInterface]} {
    oo::define ::InputAutomationModuleFactoryInterface superclass ::JObject
} else {
oo::class create ::InputAutomationModuleFactoryInterface {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleFactoryInterface {
    method initDefaults_InputAutomationModuleFactoryInterface {} {
    }
    method initFields_InputAutomationModuleFactoryInterface {} {
        return
    }

    constructor {} {
        next
    }
    

    method getName {} {
        return {}
    }
    

    method getConfigurationJPanel {} {
        return {}
    }
    

    method getHelpSet {} {
        return {}
    }
    

    method getInstance {} {
        return {}
    }
}
jregisterclass {org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface} ::InputAutomationModuleFactoryInterface

namespace eval ::InputAutomationModuleFactoryInterface {
}


