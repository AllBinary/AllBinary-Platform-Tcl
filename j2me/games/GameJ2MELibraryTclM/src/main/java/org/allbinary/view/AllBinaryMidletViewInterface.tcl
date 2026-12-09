# Generated Code Do Not Modify
# package org.allbinary.view

if {[info object isa class ::AllBinaryMidletViewInterface]} {
    oo::define ::AllBinaryMidletViewInterface superclass ::JObject
} else {
oo::class create ::AllBinaryMidletViewInterface {
    superclass ::JObject
}
}

oo::define ::AllBinaryMidletViewInterface {
    method initDefaults_AllBinaryMidletViewInterface {} {
    }
    method initFields_AllBinaryMidletViewInterface {} {
        return
    }
    

    method onResume {} {
        ::error [jexception AbstractMethodError onResume]
    }
    

    method onPause {} {
        ::error [jexception AbstractMethodError onPause]
    }
    

    method onDestroy {} {
        ::error [jexception AbstractMethodError onDestroy]
    }
}
jregisterclass {org.allbinary.view.AllBinaryMidletViewInterface} ::AllBinaryMidletViewInterface {::MidletCompositeInterface ::EmulatorViewInterface ::DemoGameMidletEventListener ::GameInitializedListenerInterface}

namespace eval ::AllBinaryMidletViewInterface {
}


