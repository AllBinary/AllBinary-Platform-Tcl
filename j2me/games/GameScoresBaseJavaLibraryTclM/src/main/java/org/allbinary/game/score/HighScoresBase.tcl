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
# package org.allbinary.game.score

if {[info object isa class ::HighScoresBase]} {
    oo::define ::HighScoresBase superclass ::JObject
} else {
oo::class create ::HighScoresBase {
    superclass ::JObject
}
}

oo::define ::HighScoresBase {
    method initDefaults_HighScoresBase {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_HighScoresBase {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_HighScoresBase
        next
        my initFields_HighScoresBase
    }
    

    method fetchHighScores {gameInfo highScoresResultsListener} {
        ::error [jexception RuntimeException {}]
    }
    

    method fetchHighScoresPreload {gameInfo highScoresResultsListener preload} {
        ::error [jexception RuntimeException {}]
    }
    

    method createHighScoresHelper {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.game.score.HighScoresBase} ::HighScoresBase {::HighScoresFactoryInterface}

namespace eval ::HighScoresBase {
}


