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

if {[info object isa class ::KeyNameDefaultComboBoxModelFactory]} {
    oo::define ::KeyNameDefaultComboBoxModelFactory superclass ::JObject
} else {
oo::class create ::KeyNameDefaultComboBoxModelFactory {
    superclass ::JObject
}
}

oo::define ::KeyNameDefaultComboBoxModelFactory {
    method initDefaults_KeyNameDefaultComboBoxModelFactory {} {
    }
    method initFields_KeyNameDefaultComboBoxModelFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory} ::KeyNameDefaultComboBoxModelFactory

namespace eval ::KeyNameDefaultComboBoxModelFactory {
    proc getInstance {} {
        set defaultComboBoxModel [::DefaultComboBoxModel new]
        set keyArray [::KeySingletonFactory::getArray]
        for {set index 0} {[expr {$index < [$keyArray length]}]} {jpostincr index 1} {
            set keyAsString [::KeyEvent::getKeyText [$keyArray get $index]]
            $defaultComboBoxModel addElement $keyAsString
        }
        return $defaultComboBoxModel
    }
}


