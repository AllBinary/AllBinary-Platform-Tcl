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

if {[info object isa class ::TimeIntervalActionScriptConditionInterface]} {
    oo::define ::TimeIntervalActionScriptConditionInterface superclass ::JObject
} else {
oo::class create ::TimeIntervalActionScriptConditionInterface {
    superclass ::JObject
}
}

oo::define ::TimeIntervalActionScriptConditionInterface {
    method initDefaults_TimeIntervalActionScriptConditionInterface {} {
    }
    method initFields_TimeIntervalActionScriptConditionInterface {} {
        return
    }
    

    method getTimeDelayHelper {} {
        ::error [jexception AbstractMethodError getTimeDelayHelper]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionInterface} ::TimeIntervalActionScriptConditionInterface

namespace eval ::TimeIntervalActionScriptConditionInterface {
}


