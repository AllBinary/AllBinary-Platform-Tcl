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
# package org.allbinary.view.event

if {[info object isa class ::ViewPositionEventListenerInterface]} {
    oo::define ::ViewPositionEventListenerInterface superclass ::JObject
} else {
oo::class create ::ViewPositionEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::ViewPositionEventListenerInterface {
    method initDefaults_ViewPositionEventListenerInterface {} {
    }
    method initFields_ViewPositionEventListenerInterface {} {
        return
    }
    

    method onChangeEvent {layerManagerEvent} {
        ::error [jexception AbstractMethodError onChangeEvent]
    }
}
jregisterclass {org.allbinary.view.event.ViewPositionEventListenerInterface} ::ViewPositionEventListenerInterface {::EventListenerInterface}

namespace eval ::ViewPositionEventListenerInterface {
}


