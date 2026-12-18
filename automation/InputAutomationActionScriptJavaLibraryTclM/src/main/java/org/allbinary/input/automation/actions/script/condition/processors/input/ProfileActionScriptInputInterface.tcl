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

if {[info object isa class ::ProfileActionScriptInputInterface]} {
    oo::define ::ProfileActionScriptInputInterface superclass ::JObject
} else {
oo::class create ::ProfileActionScriptInputInterface {
    superclass ::JObject
}
}

oo::define ::ProfileActionScriptInputInterface {
    method initDefaults_ProfileActionScriptInputInterface {} {
    }
    method initFields_ProfileActionScriptInputInterface {} {
        return
    }
    

    method setInputRobotInterface {inputRobotInterface} {
        ::error [jexception AbstractMethodError setInputRobotInterface]
    }
    

    method getInputRobotInterface {} {
        ::error [jexception AbstractMethodError getInputRobotInterface]
    }
    

    method getTime {} {
        ::error [jexception AbstractMethodError getTime]
    }
    

    method setTime {time} {
        ::error [jexception AbstractMethodError setTime]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface} ::ProfileActionScriptInputInterface {::ProfileActionScriptProcessorInterface}

namespace eval ::ProfileActionScriptInputInterface {
}


