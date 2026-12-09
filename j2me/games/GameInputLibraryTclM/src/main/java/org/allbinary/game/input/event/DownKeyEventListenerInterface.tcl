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

if {[info object isa class ::DownKeyEventListenerInterface]} {
    oo::define ::DownKeyEventListenerInterface superclass ::JObject
} else {
oo::class create ::DownKeyEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::DownKeyEventListenerInterface {
    method initDefaults_DownKeyEventListenerInterface {} {
    }
    method initFields_DownKeyEventListenerInterface {} {
        return
    }
    

    method onDownKeyEvent {keyInteger} {
        ::error [jexception AbstractMethodError onDownKeyEvent]
    }
    

    method onDownKey {keyInteger} {
        ::error [jexception AbstractMethodError onDownKey]
    }
}
jregisterclass {org.allbinary.game.input.event.DownKeyEventListenerInterface} ::DownKeyEventListenerInterface {::EventListenerInterface}

namespace eval ::DownKeyEventListenerInterface {
}


