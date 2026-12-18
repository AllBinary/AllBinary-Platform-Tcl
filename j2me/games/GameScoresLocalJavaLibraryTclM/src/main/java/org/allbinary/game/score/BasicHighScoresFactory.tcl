# Generated Code Do Not Modify
# package org.allbinary.game.score
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HighScoresBase}

if {[info object isa class ::BasicHighScoresFactory]} {
    oo::define ::BasicHighScoresFactory superclass ::HighScoresBase
} else {
oo::class create ::BasicHighScoresFactory {
    superclass ::HighScoresBase
}
}

oo::define ::BasicHighScoresFactory {
    method initDefaults_BasicHighScoresFactory {} {
        my variable logUtil abeClientInformation highScoresArray TOP SCORES PERSONAL_HIGH_SCORES FETCH
        set logUtil {}
        set abeClientInformation {}
        set highScoresArray {}
        set TOP {}
        set SCORES {}
        set PERSONAL_HIGH_SCORES {}
        set FETCH {}
    }
    method initFields_BasicHighScoresFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset highScoresArray [jarray 1 {} {ClassOrInterfaceType}]
        my jset TOP "Top"
        my jset SCORES "Scores"
        my jset PERSONAL_HIGH_SCORES "Personal Top Scores"
        my jset FETCH "fetchHighScores"
        return
    }
    
    constructor {abeClientInformation softwareInformation} {
        my initDefaults_BasicHighScoresFactory
        next
        my initFields_BasicHighScoresFactory
        my jset abeClientInformation $abeClientInformation
    }
    

    method fetchHighScores {gameInfo highScoresResultsListener} {
        [my jget logUtil] putF "Getting Local HighScores" [self] [my jget FETCH]
        my fetchHighScoresPreload $gameInfo $highScoresResultsListener true
    }
    

    method fetchHighScoresPreload {gameInfo highScoresResultsListener preload} {
        my variable highScoresArray
        try {
            $highScoresArray set 0 [::RecordStoreHighScores::getInstance [my jget abeClientInformation] $gameInfo [my jget TOP] [my jget PERSONAL_HIGH_SCORES] [my jget SCORES] [::ScoreComparator new true]]
            $highScoresResultsListener setHighScoresArray $highScoresArray
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [my jget FETCH] $e
        }
    }
    

    method createHighScoresHelper {} {
        return [::HighScoresHelper2 new]
    }
    
}
jregisterclass {org.allbinary.game.score.BasicHighScoresFactory} ::BasicHighScoresFactory

namespace eval ::BasicHighScoresFactory {
    proc loaded {index2} {
        if {[expr {$index2 >= 0}]} {
            return true
        }
        return false
    }
}


