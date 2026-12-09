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
# package org.allbinary.input.event

if {[info object isa class ::VirtualKeyboardEventListenerInterface]} {
    oo::define ::VirtualKeyboardEventListenerInterface superclass ::JObject
} else {
oo::class create ::VirtualKeyboardEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::VirtualKeyboardEventListenerInterface {
    method initDefaults_VirtualKeyboardEventListenerInterface {} {
    }
    method initFields_VirtualKeyboardEventListenerInterface {} {
        return
    }
    

    method onVirtualKeyboardEvent {virtualKeyboardEvent} {
        ::error [jexception AbstractMethodError onVirtualKeyboardEvent]
    }
}
jregisterclass {org.allbinary.input.event.VirtualKeyboardEventListenerInterface} ::VirtualKeyboardEventListenerInterface {::EventListenerInterface}

namespace eval ::VirtualKeyboardEventListenerInterface {
}


