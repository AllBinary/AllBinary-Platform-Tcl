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
# package org.allbinary.game
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameAdStateBase}

if {[info object isa class ::GameAdState]} {
    oo::define ::GameAdState superclass ::GameAdStateBase
} else {
oo::class create ::GameAdState {
    superclass ::GameAdStateBase
}
}

oo::define ::GameAdState {
    method initDefaults_GameAdState {} {
    }
    method initFields_GameAdState {} {
        return
    }
    
    constructor {adConfiguration} {
        my initDefaults_GameAdState
        next $adConfiguration
        my initFields_GameAdState
        [::VirtualKeyboardEventHandler::getInstance] addListenerInterface [self]
    }
    

    method onVirtualKeyboardEvent {virtualKeyboardEvent} {
    }
    

    method onEvent {eventObject} {
        my [jsupermethod [self class] onEvent] $eventObject
    }
}
jregisterclass {org.allbinary.game.GameAdState} ::GameAdState {::VirtualKeyboardEventListenerInterface}

namespace eval ::GameAdState {
}


