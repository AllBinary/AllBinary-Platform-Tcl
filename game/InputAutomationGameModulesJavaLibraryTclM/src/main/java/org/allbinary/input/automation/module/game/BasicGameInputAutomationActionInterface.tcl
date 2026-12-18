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
# package org.allbinary.input.automation.module.game

if {[info object isa class ::BasicGameInputAutomationActionInterface]} {
    oo::define ::BasicGameInputAutomationActionInterface superclass ::JObject
} else {
oo::class create ::BasicGameInputAutomationActionInterface {
    superclass ::JObject
}
}

oo::define ::BasicGameInputAutomationActionInterface {
    method initDefaults_BasicGameInputAutomationActionInterface {} {
    }
    method initFields_BasicGameInputAutomationActionInterface {} {
        return
    }
    

    method attack {rectangle} {
        ::error [jexception AbstractMethodError attack]
    }
    

    method target {rectangle} {
        ::error [jexception AbstractMethodError target]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.BasicGameInputAutomationActionInterface} ::BasicGameInputAutomationActionInterface {::InputAutomationActionInterface}

namespace eval ::BasicGameInputAutomationActionInterface {
}


