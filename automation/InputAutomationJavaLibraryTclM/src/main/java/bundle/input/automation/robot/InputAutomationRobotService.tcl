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
# package bundle.input.automation.robot

if {[info object isa class ::InputAutomationRobotService]} {
    oo::define ::InputAutomationRobotService superclass ::JObject
} else {
oo::class create ::InputAutomationRobotService {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotService {
    method initDefaults_InputAutomationRobotService {} {
        my variable inputRobotInterfaceArray
        set inputRobotInterfaceArray {}
    }
    method initFields_InputAutomationRobotService {} {
        
        return
    }
    
    constructor {inputRobotInterfaceArray} {
        my initDefaults_InputAutomationRobotService
        next
        my setInputRobotInterfaceArray $inputRobotInterfaceArray
    }
    

    method getInputRobotInterfaceArray {} {
        return [my jget inputRobotInterfaceArray]
    }
    

    method setInputRobotInterfaceArray {inputRobotInterfaceArray} {
        my jset inputRobotInterfaceArray $inputRobotInterfaceArray
    }
}
jregisterclass {bundle.input.automation.robot.InputAutomationRobotService} ::InputAutomationRobotService {::InputAutomationRobotServiceInterface}

namespace eval ::InputAutomationRobotService {
}


