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
# package org.allbinary.layer.event

if {[info object isa class ::ScrollMapEventListenerInterface]} {
    oo::define ::ScrollMapEventListenerInterface superclass ::JObject
} else {
oo::class create ::ScrollMapEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::ScrollMapEventListenerInterface {
    method initDefaults_ScrollMapEventListenerInterface {} {
    }
    method initFields_ScrollMapEventListenerInterface {} {
        return
    }
    

    method onMoveEvent {layerManagerEvent} {
        ::error [jexception AbstractMethodError onMoveEvent]
    }
}
jregisterclass {org.allbinary.layer.event.ScrollMapEventListenerInterface} ::ScrollMapEventListenerInterface {::EventListenerInterface}

namespace eval ::ScrollMapEventListenerInterface {
}


