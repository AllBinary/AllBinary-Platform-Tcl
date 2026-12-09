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
# package org.allbinary.game.input.event

if {[info object isa class ::GameKeyEventListenerInterface]} {
    oo::define ::GameKeyEventListenerInterface superclass ::JObject
} else {
oo::class create ::GameKeyEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::GameKeyEventListenerInterface {
    method initDefaults_GameKeyEventListenerInterface {} {
    }
    method initFields_GameKeyEventListenerInterface {} {
        return
    }
}
jregisterclass {org.allbinary.game.input.event.GameKeyEventListenerInterface} ::GameKeyEventListenerInterface {::DownGameKeyEventListenerInterface ::UpGameKeyEventListenerInterface ::PressGameKeyEventListenerInterface}

namespace eval ::GameKeyEventListenerInterface {
}


