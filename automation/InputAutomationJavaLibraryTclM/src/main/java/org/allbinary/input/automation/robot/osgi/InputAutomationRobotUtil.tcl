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

if {[info object isa class ::InputAutomationRobotUtil]} {
    oo::define ::InputAutomationRobotUtil superclass ::JObject
} else {
oo::class create ::InputAutomationRobotUtil {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotUtil {
    method initDefaults_InputAutomationRobotUtil {} {
    }
    method initFields_InputAutomationRobotUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil} ::InputAutomationRobotUtil

namespace eval ::InputAutomationRobotUtil {
    proc getChangeEvent {inputRobotInterface} {
        set inputAutomationRobotInterfaceWrapper [::InputAutomationRobotInterfaceWrapper new $inputRobotInterface]
        set inputAutomationRobotChangeEvent [::InputAutomationRobotChangeEvent new $inputAutomationRobotInterfaceWrapper]
        return $inputAutomationRobotChangeEvent
    }
}


