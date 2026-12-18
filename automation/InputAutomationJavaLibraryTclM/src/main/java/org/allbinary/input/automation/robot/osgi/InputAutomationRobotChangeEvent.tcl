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
# package org.allbinary.input.automation.robot.osgi

if {[info object isa class ::InputAutomationRobotChangeEvent]} {
    oo::define ::InputAutomationRobotChangeEvent superclass ::JObject
} else {
oo::class create ::InputAutomationRobotChangeEvent {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotChangeEvent {
    method initDefaults_InputAutomationRobotChangeEvent {} {
        my variable inputAutomationRobotInterfaceWrapper
        set inputAutomationRobotInterfaceWrapper {}
    }
    method initFields_InputAutomationRobotChangeEvent {} {
        
        return
    }
    
    constructor {inputAutomationRobotInterfaceWrapper} {
        my initDefaults_InputAutomationRobotChangeEvent
        next
        my setInputAutomationRobotInterfaceWrapper $inputAutomationRobotInterfaceWrapper
    }
    

    method getInputAutomationRobotInterfaceWrapper {} {
        return [my jget inputAutomationRobotInterfaceWrapper]
    }
    

    method setInputAutomationRobotInterfaceWrapper {inputAutomationRobotInterfaceWrapper} {
        my jset inputAutomationRobotInterfaceWrapper $inputAutomationRobotInterfaceWrapper
    }
}
jregisterclass {org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent} ::InputAutomationRobotChangeEvent

namespace eval ::InputAutomationRobotChangeEvent {
}


