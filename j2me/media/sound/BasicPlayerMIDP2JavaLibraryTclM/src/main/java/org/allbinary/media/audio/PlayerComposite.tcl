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
# package org.allbinary.media.audio

#BasicPlayerMIDP2
if {[info object isa class ::PlayerComposite]} {
    oo::define ::PlayerComposite superclass ::JObject
} else {
oo::class create ::PlayerComposite {
    superclass ::JObject
}
}

oo::define ::PlayerComposite {
    method initDefaults_PlayerComposite {} {
        my variable logUtil commonStrings player timeElapsedHelper gameTickTimeDelayHelper
        set logUtil {}
        set commonStrings {}
        set player {}
        set timeElapsedHelper {}
        set gameTickTimeDelayHelper {}
    }
    method initFields_PlayerComposite {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset timeElapsedHelper [::TimeDelayHelper new 0]
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        return
    }
    
    constructor {player repeatTime} {
        my initDefaults_PlayerComposite
        next
        my initFields_PlayerComposite
        my jset player $player
        [my jget timeElapsedHelper] jset delay $repeatTime
    }
    

    method addPlayerListener {playerListener} {
        [my jget player] addPlayerListener $playerListener
    }
    

    method removePlayerListener {playerListener} {
        [my jget player] removePlayerListener $playerListener
    }
    

    method close {} {
        [my jget player] close
    }
    

    method deallocate {} {
        [my jget player] deallocate
    }
    

    method getContentType {} {
        return [[my jget player] getContentType]
    }
    

    method getDuration {} {
        return [[my jget player] getDuration]
    }
    

    method getMediaTime {} {
        return [[my jget player] getMediaTime]
    }
    

    method getTimeBase {} {
        return [[my jget player] getTimeBase]
    }
    

    method setTimeBase {timeBase} {
        [my jget player] setTimeBase $timeBase
    }
    

    method prefetch {} {
        try {
            [my jget player] prefetch
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "prefetch" $e
        }
    }
    

    method realize {} {
        try {
            [my jget player] realize
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "realize" $e
        }
    }
    

    method getState {} {
        return [[my jget player] getState]
    }
    

    method setLoopCount {count} {
        [my jget player] setLoopCount $count
    }
    

    method setMediaTime {now} {
        try {
            return [[my jget player] setMediaTime $now]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "setMediaTime" $e
            return [expr {-1}]
        }
    }
    

    method start {} {
        my variable commonStrings
        try {
            if {[[my jget timeElapsedHelper] isTime [[my jget gameTickTimeDelayHelper] jget startTime]]} {
                [my jget player] start
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget START_METHOD_NAME] $e
        }
    }
    

    method stop {} {
        try {
            [my jget player] stop
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "stop" $e
        }
    }
    

    method getControl {controlType} {
        return [[my jget player] getControl $controlType]
    }
    

    method getControls {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setVolume {leftVolume rightVolume} {
        set controllable2 [my jget player]
        $controllable2 setVolume $leftVolume $rightVolume
    }
    

    method getPlayerP {} {
        return [my jget player]
    }
}
jregisterclass {org.allbinary.media.audio.PlayerComposite} ::PlayerComposite {::Controllable ::Player}

namespace eval ::PlayerComposite {
    proc staticGet_UNREALIZED {} {::Player::staticGet_UNREALIZED}
    proc staticGet_REALIZED {} {::Player::staticGet_REALIZED}
    proc staticGet_PREFETCHED {} {::Player::staticGet_PREFETCHED}
    proc staticGet_STARTED {} {::Player::staticGet_STARTED}
    proc staticGet_CLOSED {} {::Player::staticGet_CLOSED}
    proc staticGet_TIME_UNKNOWN {} {::Player::staticGet_TIME_UNKNOWN}
}


