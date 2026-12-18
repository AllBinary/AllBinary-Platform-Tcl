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

if {[info object isa class ::RemoteHighScoresSubmissionProcessorInterface]} {
    oo::define ::RemoteHighScoresSubmissionProcessorInterface superclass ::JObject
} else {
oo::class create ::RemoteHighScoresSubmissionProcessorInterface {
    superclass ::JObject
}
}

oo::define ::RemoteHighScoresSubmissionProcessorInterface {
    method initDefaults_RemoteHighScoresSubmissionProcessorInterface {} {
    }
    method initFields_RemoteHighScoresSubmissionProcessorInterface {} {
        return
    }
    

    method process {remoteHighScores abeClientInformation highScore} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorInterface} ::RemoteHighScoresSubmissionProcessorInterface

namespace eval ::RemoteHighScoresSubmissionProcessorInterface {
}


