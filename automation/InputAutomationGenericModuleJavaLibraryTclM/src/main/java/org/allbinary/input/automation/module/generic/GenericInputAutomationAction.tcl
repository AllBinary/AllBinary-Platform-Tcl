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

if {[info object isa class ::GenericInputAutomationAction]} {
    oo::define ::GenericInputAutomationAction superclass ::JObject
} else {
oo::class create ::GenericInputAutomationAction {
    superclass ::JObject
}
}

oo::define ::GenericInputAutomationAction {
    method initDefaults_GenericInputAutomationAction {} {
    }
    method initFields_GenericInputAutomationAction {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method test {} {
    }
    

    method getInputRobotInterfaceArray {} {
        return {}
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.GenericInputAutomationAction} ::GenericInputAutomationAction {::InputAutomationActionInterface}

namespace eval ::GenericInputAutomationAction {
}


