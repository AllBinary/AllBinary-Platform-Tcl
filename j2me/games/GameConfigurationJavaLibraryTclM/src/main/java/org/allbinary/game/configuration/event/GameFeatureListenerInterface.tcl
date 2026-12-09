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

if {[info object isa class ::GameFeatureListenerInterface]} {
    oo::define ::GameFeatureListenerInterface superclass ::JObject
} else {
oo::class create ::GameFeatureListenerInterface {
    superclass ::JObject
}
}

oo::define ::GameFeatureListenerInterface {
    method initDefaults_GameFeatureListenerInterface {} {
    }
    method initFields_GameFeatureListenerInterface {} {
        return
    }
    

    method onGameFeatureChange {gameFeatureEvent} {
        ::error [jexception AbstractMethodError onGameFeatureChange]
    }
}
jregisterclass {org.allbinary.game.configuration.event.GameFeatureListenerInterface} ::GameFeatureListenerInterface {::EventListenerInterface}

namespace eval ::GameFeatureListenerInterface {
}


