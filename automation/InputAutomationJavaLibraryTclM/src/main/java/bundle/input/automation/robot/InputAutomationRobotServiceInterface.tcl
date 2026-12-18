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

if {[info object isa class ::InputAutomationRobotServiceInterface]} {
    oo::define ::InputAutomationRobotServiceInterface superclass ::JObject
} else {
oo::class create ::InputAutomationRobotServiceInterface {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotServiceInterface {
    method initDefaults_InputAutomationRobotServiceInterface {} {
    }
    method initFields_InputAutomationRobotServiceInterface {} {
        return
    }
    

    method getInputRobotInterfaceArray {} {
        ::error [jexception AbstractMethodError getInputRobotInterfaceArray]
    }
}
jregisterclass {bundle.input.automation.robot.InputAutomationRobotServiceInterface} ::InputAutomationRobotServiceInterface {::OSGIServiceInterface}

namespace eval ::InputAutomationRobotServiceInterface {
}


