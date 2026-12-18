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

if {[info object isa class ::RemoteHighScoresProcessor]} {
    oo::define ::RemoteHighScoresProcessor superclass ::JObject
} else {
oo::class create ::RemoteHighScoresProcessor {
    superclass ::JObject
}
}

oo::define ::RemoteHighScoresProcessor {
    method initDefaults_RemoteHighScoresProcessor {} {
        my variable logUtil commonStrings noCrypt
        set logUtil {}
        set commonStrings {}
        set noCrypt {}
    }
    method initFields_RemoteHighScoresProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset noCrypt [::NoCrypt new]
        return
    }
    
    constructor {} {
        my initDefaults_RemoteHighScoresProcessor
        next
        my initFields_RemoteHighScoresProcessor
    }
    

    method process {remoteHighScores abeClientInformation gameInfo} {
        [my jget logUtil] putF "Begin Remote HighScores Retrieval" [self] [[my jget commonStrings] jget PROCESS]
        set gameInfoData [::GameInfoData::getInstance]
        set hashtable [$abeClientInformation toHashtable]
        [::HashtableUtil::getInstance] putAll [$gameInfo toHashtable] $hashtable
        $hashtable put [$gameInfoData jget SOFTWARE_INFORMATION] [jstr [$remoteHighScores getSoftwareInformation]]
        $hashtable put [$remoteHighScores jget ASCENDING] [jstr [$remoteHighScores getAscending]]
        set displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        $hashtable put [$displayInfoSingleton jget ORIENTATION] [[::BooleanFactory::getInstance] toStringb [$displayInfoSingleton isPortrait]]
        $hashtable put [[::RemoteHighScoresData::getInstance] jget GAME_CONFIGURATION] [jstr [::GameConfigurationCentral::getInstance]]
        if {[::XmlRpcAbeClient::staticGet_isOnline]} {
            set resultHashtable [[::XmlRpcRemoteHighScoresClient new $abeClientInformation "highscoresservicessl.php" "HighScoresService.process"] get $hashtable [my jget noCrypt]]
            $remoteHighScores update $resultHashtable
        }
    }
}
jregisterclass {org.allbinary.game.score.remote.RemoteHighScoresProcessor} ::RemoteHighScoresProcessor {::RemoteHighScoresProcessorInterface}

namespace eval ::RemoteHighScoresProcessor {
}


