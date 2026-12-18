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
# package org.allbinary.game.layer.hud.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::GameNotificationEvent]} {
    oo::define ::GameNotificationEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::GameNotificationEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::GameNotificationEvent {
    method initDefaults_GameNotificationEvent {} {
        my variable string seconds basicColor removeable
        set string {}
        set seconds {}
        set basicColor {}
        set removeable {}
    }
    method initFields_GameNotificationEvent {} {
        my jset string [[::StringUtil::getInstance] jget EMPTY_STRING]
        
        my jset basicColor [[::BasicColorFactory::getInstance] jget BLACK]
        
        return
    }
    
    constructor {anyType string seconds basicColor permanent} {
        my initDefaults_GameNotificationEvent
        next $anyType
        my initFields_GameNotificationEvent
        my setString $string
        my jset seconds $seconds
        my setBasicColorP $basicColor
        my jset removeable $permanent
    }
    

    method getString {} {
        return [my jget string]
    }
    

    method getSeconds {} {
        return [my jget seconds]
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method getPermanent {} {
        return [my jget removeable]
    }
    

    method setString {string} {
        my jset string $string
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
    }
}
jregisterclass {org.allbinary.game.layer.hud.event.GameNotificationEvent} ::GameNotificationEvent

namespace eval ::GameNotificationEvent {
}


