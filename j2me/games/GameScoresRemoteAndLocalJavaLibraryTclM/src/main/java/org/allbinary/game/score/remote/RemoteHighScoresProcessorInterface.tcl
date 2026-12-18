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

if {[info object isa class ::RemoteHighScoresProcessorInterface]} {
    oo::define ::RemoteHighScoresProcessorInterface superclass ::JObject
} else {
oo::class create ::RemoteHighScoresProcessorInterface {
    superclass ::JObject
}
}

oo::define ::RemoteHighScoresProcessorInterface {
    method initDefaults_RemoteHighScoresProcessorInterface {} {
    }
    method initFields_RemoteHighScoresProcessorInterface {} {
        return
    }
    

    method process {remoteHighScores abeClientInformation gameInfo} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.game.score.remote.RemoteHighScoresProcessorInterface} ::RemoteHighScoresProcessorInterface

namespace eval ::RemoteHighScoresProcessorInterface {
}


