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
# package org.allbinary.game.score.remote

if {[info object isa class ::RemoteHighScoresData]} {
    oo::define ::RemoteHighScoresData superclass ::JObject
} else {
oo::class create ::RemoteHighScoresData {
    superclass ::JObject
}
}

oo::define ::RemoteHighScoresData {
    method initDefaults_RemoteHighScoresData {} {
        my variable HIGH_SCORES CUSTOMER_USER_NAME DISPLAY_NAME SCORE GAME_INFO GAME_CONFIGURATION
        set HIGH_SCORES {}
        set CUSTOMER_USER_NAME {}
        set DISPLAY_NAME {}
        set SCORE {}
        set GAME_INFO {}
        set GAME_CONFIGURATION {}
    }
    method initFields_RemoteHighScoresData {} {
        my jset HIGH_SCORES "HIGH_SCORES"
        my jset CUSTOMER_USER_NAME "CUSTOMER_USER_NAME"
        my jset DISPLAY_NAME "DISPLAY_NAME"
        my jset SCORE "SCORE"
        my jset GAME_INFO "GAME_INFO"
        my jset GAME_CONFIGURATION "GAME_CONFIGURATION"
        return
    }

    constructor {} {
        my initDefaults_RemoteHighScoresData
        next
        my initFields_RemoteHighScoresData
    }
    
}
jregisterclass {org.allbinary.game.score.remote.RemoteHighScoresData} ::RemoteHighScoresData

namespace eval ::RemoteHighScoresData {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::RemoteHighScoresData new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::RemoteHighScoresData::staticGet_SINGLETON]
    }
}


