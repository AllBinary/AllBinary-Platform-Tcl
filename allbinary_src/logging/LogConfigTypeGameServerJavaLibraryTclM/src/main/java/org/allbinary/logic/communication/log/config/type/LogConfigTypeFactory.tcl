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
# package org.allbinary.logic.communication.log.config.type

if {[info object isa class ::LogConfigTypeFactory]} {
    oo::define ::LogConfigTypeFactory superclass ::JObject
} else {
oo::class create ::LogConfigTypeFactory {
    superclass ::JObject
}
}

oo::define ::LogConfigTypeFactory {
    method initDefaults_LogConfigTypeFactory {} {
        my variable NO_DESCRIPTION INIT_SERVER LOBBY_SERVER GAME_SERVER GAME_SIMULATOR CUSTOM_TYPES
        set NO_DESCRIPTION {}
        set INIT_SERVER {}
        set LOBBY_SERVER {}
        set GAME_SERVER {}
        set GAME_SIMULATOR {}
        set CUSTOM_TYPES {}
    }
    method initFields_LogConfigTypeFactory {} {
        my jset NO_DESCRIPTION "No Description"
        my jset INIT_SERVER [::LogConfigType new "Init Server" [my jget NO_DESCRIPTION]]
        my jset LOBBY_SERVER [::LogConfigType new "Lobby Server" [my jget NO_DESCRIPTION]]
        my jset GAME_SERVER [::LogConfigType new "Game Server" [my jget NO_DESCRIPTION]]
        my jset GAME_SIMULATOR [::LogConfigType new "Game Simulator" [my jget NO_DESCRIPTION]]
        my jset CUSTOM_TYPES [::LogConfigType new "Custom Types" [my jget NO_DESCRIPTION]]
        return
    }
    
    
    constructor {} {
        my initDefaults_LogConfigTypeFactory
        next
        my initFields_LogConfigTypeFactory
        [::LogConfigTypes::staticGet_LOGGING] add [my jget INIT_SERVER]
    }
}
jregisterclass {org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory} ::LogConfigTypeFactory

namespace eval ::LogConfigTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogConfigTypeFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::LogConfigTypeFactory::staticGet_instance]
    }
}


