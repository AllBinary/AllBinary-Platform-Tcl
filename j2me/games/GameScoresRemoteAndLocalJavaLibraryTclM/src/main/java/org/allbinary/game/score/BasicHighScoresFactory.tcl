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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HighScoresBase ::ARunnable}

if {[info object isa class ::BasicHighScoresFactory]} {
    oo::define ::BasicHighScoresFactory superclass ::HighScoresBase
} else {
oo::class create ::BasicHighScoresFactory {
    superclass ::HighScoresBase
}
}

oo::define ::BasicHighScoresFactory {
    method initDefaults_BasicHighScoresFactory {} {
        my variable logUtil abeClientInformation softwareInformation highScoresArray TOP SCORES PERSONAL_HIGH_SCORES WORLD_TOP_SCORES FETCH
        set logUtil {}
        set abeClientInformation {}
        set softwareInformation {}
        set highScoresArray {}
        set TOP {}
        set SCORES {}
        set PERSONAL_HIGH_SCORES {}
        set WORLD_TOP_SCORES {}
        set FETCH {}
    }
    method initFields_BasicHighScoresFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        my jset highScoresArray [jarray 2 {} {ClassOrInterfaceType}]
        my jset TOP "Top"
        my jset SCORES "Scores"
        my jset PERSONAL_HIGH_SCORES "Personal Top Scores"
        my jset WORLD_TOP_SCORES "World Top Scores"
        my jset FETCH "fetchHighScores"
        return
    }
    
    constructor {abeClientInformation softwareInformation} {
        my initDefaults_BasicHighScoresFactory
        next
        my initFields_BasicHighScoresFactory
        my jset abeClientInformation $abeClientInformation
        my jset softwareInformation $softwareInformation
    }
    

    method fetchHighScores {gameInfo highScoresResultsListener} {
        [my jget logUtil] putF "Getting Remote/Local HighScores" [self] [my jget FETCH]
        my fetchHighScoresPreload $gameInfo $highScoresResultsListener true
    }
    

    method fetchHighScoresPreload {gameInfo highScoresResultsListener preload} {
        [::SecondaryThreadPool::getInstance] runTask [::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 new $gameInfo $preload $highScoresResultsListener [self]]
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

if {[info object isa class ::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1]} {
    oo::define ::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 superclass ::ARunnable
} else {
oo::class create ::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 {
    superclass ::ARunnable
}
}

oo::define ::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 {
    method initDefaults_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 {} {
        my variable gameInfo preload highScoresResultsListener jouter
        set gameInfo {}
        set preload false
        set highScoresResultsListener {}
        set jouter {}
    }
    method initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 {} {
            
            
            
            
        return
    }
        
    constructor {gameInfo preload highScoresResultsListener jouter} {
        my initDefaults_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1
            next
            my jset gameInfo $gameInfo
            my jset preload $preload
            my jset highScoresResultsListener $highScoresResultsListener
            my jset jouter $jouter
        }
        

        method run {} {
        my variable gameInfo jouter
            set logUtil [::LogUtil::getInstance]
            try {
                $logUtil putF [[$jouter jget commonStrings] jget START] [self] [$jouter jget FETCH]
                [$jouter jget highScoresArray] set 0 [::RecordStoreHighScores::getInstance [$jouter jget abeClientInformation] $gameInfo [$jouter jget TOP] [$jouter jget PERSONAL_HIGH_SCORES] [$jouter jget SCORES] [::ScoreComparator new true]]
                set gameType [$gameInfo getGameType]
                set gameTypeFactory [::GameTypeFactory::getInstance]
                set gameInfo2 $gameInfo
                if {[expr {[expr {$gameType eq [$gameTypeFactory jget SINGLE_PLAYER]}] || [expr {$gameType eq [$gameTypeFactory jget BOT]}]}]} {
                    set gameInfo2 [[::BasicHighScoresGameInfoFactory::getInstance] jget SINGLE_PLAYER_SERVER]
                } elseif {[expr {$gameType eq [$gameTypeFactory jget MULTI_PLAYER]}]} {
                    set gameInfo2 [[::BasicHighScoresGameInfoFactory::getInstance] jget MULTI_PLAYER_SERVER]
                }
                [$jouter jget highScoresArray] set 1 [::RemoteHighScores::getInstancePreload [$jouter jget abeClientInformation] [$jouter jget softwareInformation] $gameInfo2 [$jouter jget WORLD_TOP_SCORES] [$jouter jget SCORES] [[::BooleanFactory::getInstance] jget FALSE] [my jget preload]]
                $logUtil putF [[$jouter jget commonStrings] jget END] [self] [$jouter jget FETCH]
                [::LastFetchHighScoresFactory::getInstance] jset highScoresArray [$jouter jget highScoresArray]
                [my jget highScoresResultsListener] setHighScoresArray [$jouter jget highScoresArray]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [$jouter jget FETCH] $e
            }
        }
}
jregisterclass {org.allbinary.game.score.BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1} ::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1

namespace eval ::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 {
}


