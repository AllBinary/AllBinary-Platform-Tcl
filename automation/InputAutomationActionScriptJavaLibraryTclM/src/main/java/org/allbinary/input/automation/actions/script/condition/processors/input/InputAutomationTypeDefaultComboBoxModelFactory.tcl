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
# package org.allbinary.input.automation.actions.script.condition.processors.input

if {[info object isa class ::InputAutomationTypeDefaultComboBoxModelFactory]} {
    oo::define ::InputAutomationTypeDefaultComboBoxModelFactory superclass ::JObject
} else {
oo::class create ::InputAutomationTypeDefaultComboBoxModelFactory {
    superclass ::JObject
}
}

oo::define ::InputAutomationTypeDefaultComboBoxModelFactory {
    method initDefaults_InputAutomationTypeDefaultComboBoxModelFactory {} {
    }
    method initFields_InputAutomationTypeDefaultComboBoxModelFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeDefaultComboBoxModelFactory} ::InputAutomationTypeDefaultComboBoxModelFactory

namespace eval ::InputAutomationTypeDefaultComboBoxModelFactory {
    proc getInstance {} {
        set defaultComboBoxModel [::DefaultComboBoxModel new]
        set set [[[::InputRobotFactory::getInstance] get] keySet]
        set nameArray [$set toArray]
        set size [$nameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $defaultComboBoxModel addElement [$nameArray get $index]
        }
        return $defaultComboBoxModel
    }
}


