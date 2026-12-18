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

if {[info object isa class ::GameTypeFactory]} {
    oo::define ::GameTypeFactory superclass ::JObject
} else {
oo::class create ::GameTypeFactory {
    superclass ::JObject
}
}

oo::define ::GameTypeFactory {
    method initDefaults_GameTypeFactory {} {
        my variable NULL_GAME_TYPE_ARRAY NONE SINGLE_PLAYER MULTI_PLAYER BOT
        set NULL_GAME_TYPE_ARRAY {}
        set NONE {}
        set SINGLE_PLAYER {}
        set MULTI_PLAYER {}
        set BOT {}
    }
    method initFields_GameTypeFactory {} {
        my jset NULL_GAME_TYPE_ARRAY [jarray 0 {} {ClassOrInterfaceType}]
        my jset NONE [::GameType new [[::StringUtil::getInstance] jget NULL_STRING]]
        my jset SINGLE_PLAYER [::GameType new "Single Player"]
        my jset MULTI_PLAYER [::GameType new "Multi Player"]
        my jset BOT [::GameType new "Artificial Player"]
        return
    }

    constructor {} {
        my initDefaults_GameTypeFactory
        next
        my initFields_GameTypeFactory
    }
    
}
jregisterclass {org.allbinary.game.GameTypeFactory} ::GameTypeFactory

namespace eval ::GameTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameTypeFactory new]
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
        return [::GameTypeFactory::staticGet_instance]
    }
}


