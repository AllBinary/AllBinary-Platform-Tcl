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

if {[info object isa class ::InputAutomationRobotChangeListener]} {
    oo::define ::InputAutomationRobotChangeListener superclass ::JObject
} else {
oo::class create ::InputAutomationRobotChangeListener {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotChangeListener {
    method initDefaults_InputAutomationRobotChangeListener {} {
    }
    method initFields_InputAutomationRobotChangeListener {} {
        return
    }
    

    method onAdd {inputAutomationRobotChangeEvent} {
        ::error [jexception AbstractMethodError onAdd]
    }
    

    method onRemove {inputAutomationRobotChangeEvent} {
        ::error [jexception AbstractMethodError onRemove]
    }
}
jregisterclass {bundle.input.automation.robot.InputAutomationRobotChangeListener} ::InputAutomationRobotChangeListener

namespace eval ::InputAutomationRobotChangeListener {
}


