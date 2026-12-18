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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HighScores}

if {[info object isa class ::RemoteHighScores]} {
    oo::define ::RemoteHighScores superclass ::HighScores
} else {
oo::class create ::RemoteHighScores {
    superclass ::HighScores
}
}

oo::define ::RemoteHighScores {
    method initDefaults_RemoteHighScores {} {
        my variable logUtil enumerationUtil abeClientInformation softwareInformation ascending ASCENDING
        set logUtil {}
        set enumerationUtil {}
        set abeClientInformation {}
        set softwareInformation {}
        set ascending {}
        set ASCENDING {}
    }
    method initFields_RemoteHighScores {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset enumerationUtil [::EnumerationUtil::getInstance]
        
        
        
        my jset ASCENDING "ASCENDING"
        return
    }
    
    constructor {abeClientInformation softwareInformation gameInfo heading columnTwoHeading ascending preload} {
        my initDefaults_RemoteHighScores
        next [jstr $gameInfo] $heading $columnTwoHeading
        my initFields_RemoteHighScores
        my jset abeClientInformation $abeClientInformation
        my jset softwareInformation $softwareInformation
        my setAscending $ascending
        if {$preload} {
            [::RemoteHighScoresProcessorFactory::getInstance] process [self] [my jget abeClientInformation] $gameInfo
        }
    }
    
    
    

    method addHighScore {newHighScore} {
        [::RemoteHighScoresSubmissionProcessorFactory::getInstance] process [self] [my jget abeClientInformation] $newHighScore
    }
    

    method update {hashtable} {
        my variable enumerationUtil
        [my getList] clear
        set vector [$hashtable get [[::RemoteHighScoresData::getInstance] jget HIGH_SCORES]]
        if {[expr {$vector ne {}}]} {
            set size [$vector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set highScoreVector [$vector get $index]
                set displayName [$highScoreVector get 0]
                set score [$highScoreVector get 1]
                set longScore [string trim $score]
                set highScore [::HighScore new [expr {-1}] $displayName {} $longScore]
                [my getList] add $highScore
            }
        } else {
            set NEXT_ELEMENT [jstr [[[::StringMaker new] append [[::CommonLabels::getInstance] jget NEXT]] append "Element: "]]
            set commonStrings [::CommonStrings::getInstance]
            set enumeration [$hashtable elements]
            set nextElement {}
            while {[$enumerationUtil hasMoreElements $enumeration]} {
                set nextElement [$enumerationUtil nextElement $enumeration]
                [my jget logUtil] putF [string cat $NEXT_ELEMENT [jstr $nextElement]] [self] [$commonStrings jget PROCESS]
            }
        }
    }
    

    method setAscending {ascending} {
        my jset ascending $ascending
    }
    

    method getAscending {} {
        return [my jget ascending]
    }
    

    method getSoftwareInformation {} {
        return [my jget softwareInformation]
    }
}
jregisterclass {org.allbinary.game.score.remote.RemoteHighScores} ::RemoteHighScores

namespace eval ::RemoteHighScores {
    variable hashTableValue {}
    variable hashTableSet 0
    proc staticGet_hashTable {} {
        variable hashTableValue
        variable hashTableSet
        if {!$hashTableSet} {
            set hashTableSet 1
            set hashTableValue [[::StdUtil::getInstance] createHashtable]
        }
        return $hashTableValue
    }
    proc staticSet_hashTable {value} {
        variable hashTableValue
        variable hashTableSet
        set hashTableSet 1
        set hashTableValue $value
    }
    proc getInstance {abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending} {
        return [::RemoteHighScores::getInstancePreload $abeClientInformation $softwareInformation $gameInfo $heading $columnTwoHeading $isAscending true]
    }
    proc getInstancePreload {abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending preload} {
        set logUtil [::LogUtil::getInstance]
        try {
            set highScores [[::RemoteHighScores::staticGet_hashTable] get $gameInfo]
            if {[expr {$highScores eq {}}]} {
                set highScores [::RemoteHighScores new $abeClientInformation $softwareInformation $gameInfo $heading $columnTwoHeading $isAscending $preload]
                [::RemoteHighScores::staticGet_hashTable] put $gameInfo $highScores
            }
            return $highScores
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [::RemoteErrorHighScoresSingletonFactory::getInstance] [$commonStrings jget GET_INSTANCE] $e
            return [::RemoteErrorHighScoresSingletonFactory::getInstance]
        }
    }
}


