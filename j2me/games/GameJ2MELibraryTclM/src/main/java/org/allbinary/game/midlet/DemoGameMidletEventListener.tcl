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
# package org.allbinary.game.midlet

if {[info object isa class ::DemoGameMidletEventListener]} {
    oo::define ::DemoGameMidletEventListener superclass ::JObject
} else {
oo::class create ::DemoGameMidletEventListener {
    superclass ::JObject
}
}

oo::define ::DemoGameMidletEventListener {
    method initDefaults_DemoGameMidletEventListener {} {
    }
    method initFields_DemoGameMidletEventListener {} {
        return
    }
    

    method onDemoStart {} {
        ::error [jexception AbstractMethodError onDemoStart]
    }
    

    method onGameStart {} {
        ::error [jexception AbstractMethodError onGameStart]
    }
    

    method onDemoGameMidletEvent {demoGameMidletEvent} {
        ::error [jexception AbstractMethodError onDemoGameMidletEvent]
    }
}
jregisterclass {org.allbinary.game.midlet.DemoGameMidletEventListener} ::DemoGameMidletEventListener {::EventListenerInterface}

namespace eval ::DemoGameMidletEventListener {
}


