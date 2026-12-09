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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::WaypointEventHandler]} {
    oo::define ::WaypointEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::WaypointEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::WaypointEventHandler {
    method initDefaults_WaypointEventHandler {} {
    }
    method initFields_WaypointEventHandler {} {
        return
    }
    
    constructor {} {
        my initDefaults_WaypointEventHandler
        next
        my initFields_WaypointEventHandler
    }
    

    method process {eventObject eventListenerInterface} {
        set waypointEventListenerInterface $eventListenerInterface
        $waypointEventListenerInterface onWaypointEvent $eventObject
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.event.WaypointEventHandler} ::WaypointEventHandler

namespace eval ::WaypointEventHandler {
}


