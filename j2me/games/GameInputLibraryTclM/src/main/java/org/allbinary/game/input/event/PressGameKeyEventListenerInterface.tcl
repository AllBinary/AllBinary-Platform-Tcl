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

if {[info object isa class ::PressGameKeyEventListenerInterface]} {
    oo::define ::PressGameKeyEventListenerInterface superclass ::JObject
} else {
oo::class create ::PressGameKeyEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::PressGameKeyEventListenerInterface {
    method initDefaults_PressGameKeyEventListenerInterface {} {
    }
    method initFields_PressGameKeyEventListenerInterface {} {
        return
    }
    

    method onPressGameKeyEvent {gameKeyEvent} {
        ::error [jexception AbstractMethodError onPressGameKeyEvent]
    }
}
jregisterclass {org.allbinary.game.input.event.PressGameKeyEventListenerInterface} ::PressGameKeyEventListenerInterface {::EventListenerInterface}

namespace eval ::PressGameKeyEventListenerInterface {
}


