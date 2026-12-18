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

if {[info object isa class ::InputAutomationRobotInterfaceWrapper]} {
    oo::define ::InputAutomationRobotInterfaceWrapper superclass ::JObject
} else {
oo::class create ::InputAutomationRobotInterfaceWrapper {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotInterfaceWrapper {
    method initDefaults_InputAutomationRobotInterfaceWrapper {} {
        my variable inputRobotInterface
        set inputRobotInterface {}
    }
    method initFields_InputAutomationRobotInterfaceWrapper {} {
        
        return
    }
    
    constructor {inputRobotInterface} {
        my initDefaults_InputAutomationRobotInterfaceWrapper
        next
        my setInputRobotInterface $inputRobotInterface
    }
    

    method getInputRobotInterface {} {
        return [my jget inputRobotInterface]
    }
    

    method setInputRobotInterface {inputRobotInterface} {
        my jset inputRobotInterface $inputRobotInterface
    }
}
jregisterclass {org.allbinary.input.automation.robot.osgi.InputAutomationRobotInterfaceWrapper} ::InputAutomationRobotInterfaceWrapper

namespace eval ::InputAutomationRobotInterfaceWrapper {
}


