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
# package org.allbinary.graphics.displayable.event

if {[info object isa class ::DisplayChangeEventListener]} {
    oo::define ::DisplayChangeEventListener superclass ::JObject
} else {
oo::class create ::DisplayChangeEventListener {
    superclass ::JObject
}
}

oo::define ::DisplayChangeEventListener {
    method initDefaults_DisplayChangeEventListener {} {
    }
    method initFields_DisplayChangeEventListener {} {
        return
    }
    

    method onDisplayChangeEvent {displayChangeEvent} {
        ::error [jexception AbstractMethodError onDisplayChangeEvent]
    }
}
jregisterclass {org.allbinary.graphics.displayable.event.DisplayChangeEventListener} ::DisplayChangeEventListener {::EventListenerInterface}

namespace eval ::DisplayChangeEventListener {
}


