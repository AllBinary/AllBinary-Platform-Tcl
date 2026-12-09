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

if {[info object isa class ::UpKeyEventListenerInterface]} {
    oo::define ::UpKeyEventListenerInterface superclass ::JObject
} else {
oo::class create ::UpKeyEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::UpKeyEventListenerInterface {
    method initDefaults_UpKeyEventListenerInterface {} {
    }
    method initFields_UpKeyEventListenerInterface {} {
        return
    }
    

    method onUpKeyEvent {keyAsInteger} {
        ::error [jexception AbstractMethodError onUpKeyEvent]
    }
}
jregisterclass {org.allbinary.game.input.event.UpKeyEventListenerInterface} ::UpKeyEventListenerInterface {::EventListenerInterface}

namespace eval ::UpKeyEventListenerInterface {
}


