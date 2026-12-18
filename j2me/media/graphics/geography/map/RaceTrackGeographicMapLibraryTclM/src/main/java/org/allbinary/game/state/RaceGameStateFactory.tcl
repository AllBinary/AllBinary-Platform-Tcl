# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.state

if {[info object isa class ::RaceGameStateFactory]} {
    oo::define ::RaceGameStateFactory superclass ::JObject
} else {
oo::class create ::RaceGameStateFactory {
    superclass ::JObject
}
}

oo::define ::RaceGameStateFactory {
    method initDefaults_RaceGameStateFactory {} {
        my variable START_GAME_STATE YELLOW_LIGHT_GAME_STATE RED_LIGHT_GAME_STATE
        set START_GAME_STATE {}
        set YELLOW_LIGHT_GAME_STATE {}
        set RED_LIGHT_GAME_STATE {}
    }
    method initFields_RaceGameStateFactory {} {
        my jset START_GAME_STATE [[::GameStateFactory::getInstance] createGameState "START_GAME_STATE"]
        my jset YELLOW_LIGHT_GAME_STATE [[::GameStateFactory::getInstance] createGameState "YELLOW_LIGHT_GAME_STATE"]
        my jset RED_LIGHT_GAME_STATE [[::GameStateFactory::getInstance] createGameState "RED_LIGHT_GAME_STATE"]
        return
    }

    constructor {} {
        my initDefaults_RaceGameStateFactory
        next
        my initFields_RaceGameStateFactory
    }
    
}
jregisterclass {org.allbinary.game.state.RaceGameStateFactory} ::RaceGameStateFactory

namespace eval ::RaceGameStateFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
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
        if {[expr {[::RaceGameStateFactory::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::RaceGameStateFactory::staticSet_instance [::RaceGameStateFactory new]
        }
        return [::RaceGameStateFactory::staticGet_instance]
    }
}


