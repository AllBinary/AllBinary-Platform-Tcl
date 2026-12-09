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
# package org.allbinary.game.layer.building.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::LocalPlayerBuildingEventHandler]} {
    oo::define ::LocalPlayerBuildingEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::LocalPlayerBuildingEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::LocalPlayerBuildingEventHandler {
    method initDefaults_LocalPlayerBuildingEventHandler {} {
    }
    method initFields_LocalPlayerBuildingEventHandler {} {
        return
    }
    
    constructor {} {
        my initDefaults_LocalPlayerBuildingEventHandler
        next
        my initFields_LocalPlayerBuildingEventHandler
    }
    
    

    method process {eventObject eventListenerInterface} {
        set buildingEventListenerInterface $eventListenerInterface
        $buildingEventListenerInterface onBuildingEvent $eventObject
    }
}
jregisterclass {org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler} ::LocalPlayerBuildingEventHandler

namespace eval ::LocalPlayerBuildingEventHandler {
    variable eventHandlerValue {}
    variable eventHandlerSet 0
    proc staticGet_eventHandler {} {
        variable eventHandlerValue
        variable eventHandlerSet
        if {!$eventHandlerSet} {
            set eventHandlerSet 1
            set eventHandlerValue [::LocalPlayerBuildingEventHandler new]
        }
        return $eventHandlerValue
    }
    proc staticSet_eventHandler {value} {
        variable eventHandlerValue
        variable eventHandlerSet
        set eventHandlerSet 1
        set eventHandlerValue $value
    }
    proc getInstance {} {
        return [::LocalPlayerBuildingEventHandler::staticGet_eventHandler]
    }
}


