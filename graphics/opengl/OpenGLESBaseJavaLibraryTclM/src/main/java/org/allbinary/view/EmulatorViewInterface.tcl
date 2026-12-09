# Generated Code Do Not Modify
# package org.allbinary.view

if {[info object isa class ::EmulatorViewInterface]} {
    oo::define ::EmulatorViewInterface superclass ::JObject
} else {
oo::class create ::EmulatorViewInterface {
    superclass ::JObject
}
}

oo::define ::EmulatorViewInterface {
    method initDefaults_EmulatorViewInterface {} {
    }
    method initFields_EmulatorViewInterface {} {
        return
    }
    

    method setMidlet {midlet} {
        ::error [jexception AbstractMethodError setMidlet]
    }
    

    method onEmulatorInitComplete {midletActivity} {
        ::error [jexception AbstractMethodError onEmulatorInitComplete]
    }
    

    method onSetDisplayable {displayable} {
        ::error [jexception AbstractMethodError onSetDisplayable]
    }
}
jregisterclass {org.allbinary.view.EmulatorViewInterface} ::EmulatorViewInterface

namespace eval ::EmulatorViewInterface {
}


