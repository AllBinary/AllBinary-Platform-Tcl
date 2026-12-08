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
# package org.allbinary.game.configuration.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::GameInitializedEventHandler]} {
    oo::define ::GameInitializedEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::GameInitializedEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::GameInitializedEventHandler {
    method initDefaults_GameInitializedEventHandler {} {
    }
    method initFields_GameInitializedEventHandler {} {
        return
    }
    
    constructor {} {
        my initDefaults_GameInitializedEventHandler
        next
        my initFields_GameInitializedEventHandler
    }
    
    

    method process {eventObject eventListenerInterface} {
        set gameInitializedListenerInterface $eventListenerInterface
        $gameInitializedListenerInterface onGameInitialized $eventObject
    }
}
jregisterclass {org.allbinary.game.configuration.event.GameInitializedEventHandler} ::GameInitializedEventHandler

namespace eval ::GameInitializedEventHandler {
    variable gameKeyEventHandlerValue {}
    variable gameKeyEventHandlerSet 0
    proc staticGet_gameKeyEventHandler {} {
        variable gameKeyEventHandlerValue
        variable gameKeyEventHandlerSet
        if {!$gameKeyEventHandlerSet} {
            set gameKeyEventHandlerSet 1
            set gameKeyEventHandlerValue [::GameInitializedEventHandler new]
        }
        return $gameKeyEventHandlerValue
    }
    proc staticSet_gameKeyEventHandler {value} {
        variable gameKeyEventHandlerValue
        variable gameKeyEventHandlerSet
        set gameKeyEventHandlerSet 1
        set gameKeyEventHandlerValue $value
    }
    proc getInstance {} {
        return [::GameInitializedEventHandler::staticGet_gameKeyEventHandler]
    }
}


