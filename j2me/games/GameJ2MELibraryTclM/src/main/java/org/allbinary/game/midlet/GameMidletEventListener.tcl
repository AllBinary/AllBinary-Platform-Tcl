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

if {[info object isa class ::GameMidletEventListener]} {
    oo::define ::GameMidletEventListener superclass ::JObject
} else {
oo::class create ::GameMidletEventListener {
    superclass ::JObject
}
}

oo::define ::GameMidletEventListener {
    method initDefaults_GameMidletEventListener {} {
    }
    method initFields_GameMidletEventListener {} {
        return
    }
    

    method onGameEnd {eventObject} {
        ::error [jexception AbstractMethodError onGameEnd]
    }
}
jregisterclass {org.allbinary.game.midlet.GameMidletEventListener} ::GameMidletEventListener {::EventListenerInterface}

namespace eval ::GameMidletEventListener {
}


