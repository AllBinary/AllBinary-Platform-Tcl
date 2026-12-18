# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

if {[info object isa class ::JTreeInterface]} {
    oo::define ::JTreeInterface superclass ::JObject
} else {
oo::class create ::JTreeInterface {
    superclass ::JObject
}
}

oo::define ::JTreeInterface {
    method initDefaults_JTreeInterface {} {
    }
    method initFields_JTreeInterface {} {
        return
    }
    

    method updateJTree {} {
        ::error [jexception AbstractMethodError updateJTree]
    }
    

    method getActionScriptJTree {} {
        ::error [jexception AbstractMethodError getActionScriptJTree]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.JTreeInterface} ::JTreeInterface

namespace eval ::JTreeInterface {
}


