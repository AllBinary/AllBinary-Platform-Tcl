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

if {[info object isa class ::RemoteHighScoresSubmissionProcessor]} {
    oo::define ::RemoteHighScoresSubmissionProcessor superclass ::JObject
} else {
oo::class create ::RemoteHighScoresSubmissionProcessor {
    superclass ::JObject
}
}

oo::define ::RemoteHighScoresSubmissionProcessor {
    method initDefaults_RemoteHighScoresSubmissionProcessor {} {
        my variable logUtil commonStrings noCrypt
        set logUtil {}
        set commonStrings {}
        set noCrypt {}
    }
    method initFields_RemoteHighScoresSubmissionProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset noCrypt [::NoCrypt new]
        return
    }
    
    constructor {} {
        my initDefaults_RemoteHighScoresSubmissionProcessor
        next
        my initFields_RemoteHighScoresSubmissionProcessor
    }
    

    method process {remoteHighScores abeClientInformation highScore} {
        my variable logUtil commonStrings
        try {
            $logUtil putF "Begin Remote HighScores Submission" [self] [$commonStrings jget PROCESS]
            set gameInfoData [::GameInfoData::getInstance]
            set hashtable [$abeClientInformation toHashtable]
            [::HashtableUtil::getInstance] putAll [[$highScore getGameInfo] toHashtable] $hashtable
            $hashtable put [[::RemoteHighScoresData::getInstance] jget CUSTOMER_USER_NAME] "None"
            $hashtable put [[::RemoteHighScoresData::getInstance] jget DISPLAY_NAME] [$highScore getName]
            $hashtable put [$gameInfoData jget SOFTWARE_INFORMATION] [jstr [$remoteHighScores getSoftwareInformation]]
            $hashtable put [$remoteHighScores jget ASCENDING] [jstr [$remoteHighScores getAscending]]
            set displayInfoSingleton [::DisplayInfoSingleton::getInstance]
            $hashtable put [$displayInfoSingleton jget ORIENTATION] [[::BooleanFactory::getInstance] toStringb [$displayInfoSingleton isPortrait]]
            $hashtable put [[::RemoteHighScoresData::getInstance] jget GAME_CONFIGURATION] [jstr [::GameConfigurationCentral::getInstance]]
            $hashtable put [[::RemoteHighScoresData::getInstance] jget SCORE] [jstr [$highScore getScore]]
            if {[::XmlRpcAbeClient::staticGet_isOnline]} {
                set resultHashtable [[::XmlRpcRemoteHighScoresClient new $abeClientInformation "highscoresubmissionservicessl.php" "HighScoreSubmissionService.process"] get $hashtable [my jget noCrypt]]
                $remoteHighScores update $resultHashtable
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget PROCESS] $e
        }
    }
}
jregisterclass {org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor} ::RemoteHighScoresSubmissionProcessor {::RemoteHighScoresSubmissionProcessorInterface}

namespace eval ::RemoteHighScoresSubmissionProcessor {
}


