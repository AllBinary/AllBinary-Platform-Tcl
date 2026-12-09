# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint.event

if {[info object isa class ::WaypointEventHandlerFactory]} {
    oo::define ::WaypointEventHandlerFactory superclass ::JObject
} else {
oo::class create ::WaypointEventHandlerFactory {
    superclass ::JObject
}
}

oo::define ::WaypointEventHandlerFactory {
    method initDefaults_WaypointEventHandlerFactory {} {
    }
    method initFields_WaypointEventHandlerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_WaypointEventHandlerFactory
        next
        my initFields_WaypointEventHandlerFactory
    }
    
    
}
jregisterclass {org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory} ::WaypointEventHandlerFactory

namespace eval ::WaypointEventHandlerFactory {
    variable eventHandlerArrayValue {}
    variable eventHandlerArraySet 0
    proc staticGet_eventHandlerArray {} {
        variable eventHandlerArrayValue
        variable eventHandlerArraySet
        if {!$eventHandlerArraySet} {
            set eventHandlerArraySet 1
            set eventHandlerArrayValue [jarrayfrom [list [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new] [::WaypointEventHandler new]] {ClassOrInterfaceType}]
        }
        return $eventHandlerArrayValue
    }
    proc staticSet_eventHandlerArray {value} {
        variable eventHandlerArrayValue
        variable eventHandlerArraySet
        set eventHandlerArraySet 1
        set eventHandlerArrayValue $value
    }
    proc getInstance {groupInterface} {
        set groupId [jint [$groupInterface getGroupId]]
        return [[::WaypointEventHandlerFactory::staticGet_eventHandlerArray] get $groupId]
    }
    proc removeAll {} {
        for {set index [jint [expr {[[::WaypointEventHandlerFactory::staticGet_eventHandlerArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [[::WaypointEventHandlerFactory::staticGet_eventHandlerArray] get $index] removeAllListeners
        }
    }
}


