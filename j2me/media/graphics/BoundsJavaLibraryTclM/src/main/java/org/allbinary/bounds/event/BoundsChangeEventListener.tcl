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
# package org.allbinary.bounds.event

if {[info object isa class ::BoundsChangeEventListener]} {
    oo::define ::BoundsChangeEventListener superclass ::JObject
} else {
oo::class create ::BoundsChangeEventListener {
    superclass ::JObject
}
}

oo::define ::BoundsChangeEventListener {
    method initDefaults_BoundsChangeEventListener {} {
    }
    method initFields_BoundsChangeEventListener {} {
        return
    }
    

    method onBoundsChangeEvent {boundsChangeEvent} {
        ::error [jexception AbstractMethodError onBoundsChangeEvent]
    }
}
jregisterclass {org.allbinary.bounds.event.BoundsChangeEventListener} ::BoundsChangeEventListener {::EventListenerInterface}

namespace eval ::BoundsChangeEventListener {
}


