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
# package org.allbinary.game.configuration.event

if {[info object isa class ::GameInitializedListenerInterface]} {
    oo::define ::GameInitializedListenerInterface superclass ::JObject
} else {
oo::class create ::GameInitializedListenerInterface {
    superclass ::JObject
}
}

oo::define ::GameInitializedListenerInterface {
    method initDefaults_GameInitializedListenerInterface {} {
    }
    method initFields_GameInitializedListenerInterface {} {
        return
    }
    

    method onGameInitialized {gameInitializedEvent} {
        ::error [jexception AbstractMethodError onGameInitialized]
    }
}
jregisterclass {org.allbinary.game.configuration.event.GameInitializedListenerInterface} ::GameInitializedListenerInterface {::EventListenerInterface}

namespace eval ::GameInitializedListenerInterface {
}


