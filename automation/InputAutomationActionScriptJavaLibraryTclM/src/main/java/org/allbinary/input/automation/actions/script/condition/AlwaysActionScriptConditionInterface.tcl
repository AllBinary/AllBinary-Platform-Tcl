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
# package org.allbinary.input.automation.actions.script.condition

if {[info object isa class ::AlwaysActionScriptConditionInterface]} {
    oo::define ::AlwaysActionScriptConditionInterface superclass ::JObject
} else {
oo::class create ::AlwaysActionScriptConditionInterface {
    superclass ::JObject
}
}

oo::define ::AlwaysActionScriptConditionInterface {
    method initDefaults_AlwaysActionScriptConditionInterface {} {
    }
    method initFields_AlwaysActionScriptConditionInterface {} {
        return
    }
    

    method setIsOn {isOn} {
        ::error [jexception AbstractMethodError setIsOn]
    }
    

    method isIsOn {} {
        ::error [jexception AbstractMethodError isIsOn]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionInterface} ::AlwaysActionScriptConditionInterface

namespace eval ::AlwaysActionScriptConditionInterface {
}


