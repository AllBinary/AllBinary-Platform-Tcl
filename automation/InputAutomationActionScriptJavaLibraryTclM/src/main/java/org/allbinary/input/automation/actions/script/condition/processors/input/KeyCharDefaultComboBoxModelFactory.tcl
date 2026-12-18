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

if {[info object isa class ::KeyCharDefaultComboBoxModelFactory]} {
    oo::define ::KeyCharDefaultComboBoxModelFactory superclass ::JObject
} else {
oo::class create ::KeyCharDefaultComboBoxModelFactory {
    superclass ::JObject
}
}

oo::define ::KeyCharDefaultComboBoxModelFactory {
    method initDefaults_KeyCharDefaultComboBoxModelFactory {} {
    }
    method initFields_KeyCharDefaultComboBoxModelFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory} ::KeyCharDefaultComboBoxModelFactory

namespace eval ::KeyCharDefaultComboBoxModelFactory {
    proc getInstance {} {
        set defaultComboBoxModel [::DefaultComboBoxModel new]
        set keyArray [::KeySingletonFactory::getArray]
        for {set index 0} {[expr {$index < [$keyArray length]}]} {jpostincr index 1} {
            set nextKey [$keyArray get $index]
            set keyStroke [::KeyStroke::getKeyStroke [junbox $nextKey intValue] 0]
            set keyChar [::KeyStrokeMap::getChar $keyStroke]
            $defaultComboBoxModel addElement [jchar $keyChar]
        }
        return $defaultComboBoxModel
    }
}


