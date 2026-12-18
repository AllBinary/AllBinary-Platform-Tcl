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

if {[info object isa class ::MouseActionScriptInputInterface]} {
    oo::define ::MouseActionScriptInputInterface superclass ::JObject
} else {
oo::class create ::MouseActionScriptInputInterface {
    superclass ::JObject
}
}

oo::define ::MouseActionScriptInputInterface {
    method initDefaults_MouseActionScriptInputInterface {} {
    }
    method initFields_MouseActionScriptInputInterface {} {
        return
    }
    

    method setPoint {point} {
        ::error [jexception AbstractMethodError setPoint]
    }
    

    method getPoint {} {
        ::error [jexception AbstractMethodError getPoint]
    }
    

    method getButtonClicks {} {
        ::error [jexception AbstractMethodError getButtonClicks]
    }
    

    method setButtonClicks {buttons} {
        ::error [jexception AbstractMethodError setButtonClicks]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface} ::MouseActionScriptInputInterface {::ProfileActionScriptInputInterface}

namespace eval ::MouseActionScriptInputInterface {
}


