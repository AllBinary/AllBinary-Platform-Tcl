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
# package org.allbinary.game.rts.technology.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::TechEventHandler]} {
    oo::define ::TechEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::TechEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::TechEventHandler {
    method initDefaults_TechEventHandler {} {
    }
    method initFields_TechEventHandler {} {
        return
    }
    
    constructor {} {
        my initDefaults_TechEventHandler
        next
        my initFields_TechEventHandler
    }
    
    

    method process {eventObject eventListenerInterface} {
        set techEventListenerInterface $eventListenerInterface
        $techEventListenerInterface onTechEvent $eventObject
    }
}
jregisterclass {org.allbinary.game.rts.technology.event.TechEventHandler} ::TechEventHandler

namespace eval ::TechEventHandler {
    variable eventHandlerValue {}
    variable eventHandlerSet 0
    proc staticGet_eventHandler {} {
        variable eventHandlerValue
        variable eventHandlerSet
        if {!$eventHandlerSet} {
            set eventHandlerSet 1
            set eventHandlerValue [::TechEventHandler new]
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
        return [::TechEventHandler::staticGet_eventHandler]
    }
}


