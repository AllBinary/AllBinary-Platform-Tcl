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

if {[info object isa class ::DownGameKeyEventListenerInterface]} {
    oo::define ::DownGameKeyEventListenerInterface superclass ::JObject
} else {
oo::class create ::DownGameKeyEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::DownGameKeyEventListenerInterface {
    method initDefaults_DownGameKeyEventListenerInterface {} {
    }
    method initFields_DownGameKeyEventListenerInterface {} {
        return
    }
    

    method onDownGameKeyEvent {gameKeyEvent} {
        ::error [jexception AbstractMethodError onDownGameKeyEvent]
    }
}
jregisterclass {org.allbinary.game.input.event.DownGameKeyEventListenerInterface} ::DownGameKeyEventListenerInterface {::EventListenerInterface}

namespace eval ::DownGameKeyEventListenerInterface {
}


