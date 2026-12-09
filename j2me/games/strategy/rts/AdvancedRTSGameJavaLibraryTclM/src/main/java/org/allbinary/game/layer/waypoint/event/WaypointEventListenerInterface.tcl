# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event

if {[info object isa class ::WaypointEventListenerInterface]} {
    oo::define ::WaypointEventListenerInterface superclass ::JObject
} else {
oo::class create ::WaypointEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::WaypointEventListenerInterface {
    method initDefaults_WaypointEventListenerInterface {} {
    }
    method initFields_WaypointEventListenerInterface {} {
        return
    }
    

    method onWaypointEvent {event} {
        ::error [jexception AbstractMethodError onWaypointEvent]
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface} ::WaypointEventListenerInterface {::EventListenerInterface}

namespace eval ::WaypointEventListenerInterface {
}


