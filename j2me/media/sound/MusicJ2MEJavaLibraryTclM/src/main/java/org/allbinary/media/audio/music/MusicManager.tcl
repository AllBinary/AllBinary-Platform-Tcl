# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

if {[info object isa class ::MusicManager]} {
    oo::define ::MusicManager superclass ::JObject
} else {
oo::class create ::MusicManager {
    superclass ::JObject
}
}

oo::define ::MusicManager {
    method initDefaults_MusicManager {} {
        my variable commonStrings commonSeps basicArrayListUtil gameTickTimeDelayHelper playerStateUtil timeDelayHelper playerListener PLAY SONG NEXT_SONG STOPPING ENDING WAITING_FOR_MEDIA_TO_END ALREADY_PLAYING ALREADY_ENDED songList currentSongSound nextSongSound reset noDuration stopped
        set commonStrings {}
        set commonSeps {}
        set basicArrayListUtil {}
        set gameTickTimeDelayHelper {}
        set playerStateUtil {}
        set timeDelayHelper {}
        set playerListener {}
        set PLAY {}
        set SONG {}
        set NEXT_SONG {}
        set STOPPING {}
        set ENDING {}
        set WAITING_FOR_MEDIA_TO_END {}
        set ALREADY_PLAYING {}
        set ALREADY_ENDED {}
        set songList {}
        set currentSongSound {}
        set nextSongSound {}
        set reset false
        set noDuration false
        set stopped false
    }
    method initFields_MusicManager {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        my jset playerStateUtil [::PlayerStateUtil::getInstance]
        my jset timeDelayHelper [::TimeDelayHelper new 0]
        my jset playerListener [::MusicManager_MusicManagerPlayerListener new [self] [self]]
        my jset PLAY "Play "
        my jset SONG " for: "
        my jset NEXT_SONG [string cat [[::CommonLabels::getInstance] jget NEXT] " Song: "]
        my jset STOPPING "Stopping Current Song: "
        my jset ENDING "Ending Current Song: "
        my jset WAITING_FOR_MEDIA_TO_END "Waiting for media to end"
        my jset ALREADY_PLAYING "Already Playing: "
        my jset ALREADY_ENDED "Last Song already ended: "
        
        my jset currentSongSound [::NoSound::getInstance]
        my jset nextSongSound [::NoSound::getInstance]
        
        
        my jset stopped true
        return
    }
    
    constructor {musicServiceClass songList} {
        my initDefaults_MusicManager
        next
        my initFields_MusicManager
        my jset songList $songList
    }
    

    method startNewSong {} {
        if {[expr {[my jget nextSongSound] eq [::NoSound::getInstance]}]} {
            set randomSongSound [[my jget basicArrayListUtil] getRandom [my jget songList]]
            my nextSong $randomSongSound 0 0
        }
        my process
    }
    

    method nextSong {nextSongSound leftVolume rightVolume} {
        ::PreLogUtil::put [jstr [[[::StringMaker new] append [my jget NEXT_SONG]] append [$nextSongSound getResource]]] [self] [[my jget commonStrings] jget PROCESS]
        my jset nextSongSound $nextSongSound
        my reset
        my jset stopped false
    }
    

    method reset {} {
        my jset reset true
    }
    

    method process {} {
        my variable commonStrings timeDelayHelper PLAY SONG STOPPING songList currentSongSound reset noDuration
        try {
            if {[my jget stopped]} {
                return
            }
            if {[expr {[$songList size] == 0}]} {
                return
            }
            if {[expr {[expr {[$timeDelayHelper isTime [[my jget gameTickTimeDelayHelper] jget startTime]] && [expr {!$noDuration}]}] || $reset}]} {
                my jset reset false
                my jset noDuration false
                set endingCurrentSongSound $currentSongSound
                set nextSongSound [my jget nextSongSound]
                my jset nextSongSound [::NoSound::getInstance]
                if {[expr {$nextSongSound eq [::NoSound::getInstance]}]} {
                    my jset currentSongSound [[::BasicArrayListUtil::getInstance] getRandom $songList]
                } else {
                    my jset currentSongSound $nextSongSound
                }
                set startingCurrentSongSound $currentSongSound
                set duration [$currentSongSound getDuration]
                $timeDelayHelper jset delay [jint $duration]
                if {[expr {$duration <= 0}]} {
                    set NO_DURATION_FOR "No Duration for: "
                    ::PreLogUtil::put [jstr [[[::StringMaker new] append $NO_DURATION_FOR] append [$currentSongSound getResource]]] [self] [$commonStrings jget PROCESS]
                    [$currentSongSound getPlayerP] addPlayerListener [my jget playerListener]
                    my jset noDuration true
                }
                if {[expr {$endingCurrentSongSound ne [::NoSound::getInstance]}]} {
                    if {[expr {[expr {$endingCurrentSongSound eq $startingCurrentSongSound}] && [expr {[[$endingCurrentSongSound getPlayerP] getState] == [::Player::staticGet_STARTED]}]}]} {
                        ::PreLogUtil::put [jstr [[[::StringMaker new] append [my jget ALREADY_PLAYING]] append [$endingCurrentSongSound getResource]]] [self] [$commonStrings jget PROCESS]
                        ::PreLogUtil::put [jstr [[[[[::StringMaker new] append $STOPPING] append [$endingCurrentSongSound getResource]] append $SONG] appendlong $duration]] [self] [$commonStrings jget PROCESS]
                        [$endingCurrentSongSound getPlayerP] stop
                        my waitForStateChange $endingCurrentSongSound $startingCurrentSongSound
                    } else {
                        if {[expr {[[$endingCurrentSongSound getPlayerP] getState] == [::Player::staticGet_STARTED]}]} {
                            ::PreLogUtil::put [jstr [[[[[::StringMaker new] append $STOPPING] append [$endingCurrentSongSound getResource]] append $SONG] appendlong $duration]] [self] [$commonStrings jget PROCESS]
                            [$endingCurrentSongSound getPlayerP] stop
                            my waitForStateChange $endingCurrentSongSound $startingCurrentSongSound
                        } else {
                            ::PreLogUtil::put [jstr [[[[::StringMaker new] append [my jget ALREADY_ENDED]] append $PLAY] append [$startingCurrentSongSound getResource]]] [self] [$commonStrings jget PROCESS]
                            if {[::AvianUtil::isAvian]} {
                                [$endingCurrentSongSound getPlayerP] stop
                                [$startingCurrentSongSound getPlayerP] stop
                            }
                            [$startingCurrentSongSound getPlayerP] start
                        }
                    }
                } else {
                    ::PreLogUtil::put [jstr [[[[[::StringMaker new] append $PLAY] append [$currentSongSound getResource]] append $SONG] appendlong $duration]] [self] [$commonStrings jget PROCESS]
                    [$currentSongSound getPlayerP] start
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set resource [[::StringUtil::getInstance] jget EMPTY_STRING]
            if {[expr {$currentSongSound ne [::NoSound::getInstance]}]} {
                set resource [$currentSongSound getResource]
            }
            ::PreLogUtil::putOE [string cat [$commonStrings jget EXCEPTION_LABEL] $resource] [self] [$commonStrings jget PROCESS] $e
        }
    }
    

    method waitForStateChange {endingCurrentSongSound startingCurrentSongSound} {
        my variable commonStrings
        while {[expr {[[$endingCurrentSongSound getPlayerP] getState] == [::Player::staticGet_STARTED]}]} {
            ::PreLogUtil::put [my jget WAITING_FOR_MEDIA_TO_END] [self] [$commonStrings jget PROCESS]
            ::Thread::sleep 100
        }
        ::PreLogUtil::put [jstr [[[[[::StringMaker new] append [[my jget playerStateUtil] convert [[$endingCurrentSongSound getPlayerP] getState]]] append [[my jget commonSeps] jget SPACE]] append [my jget PLAY]] append [$startingCurrentSongSound getResource]]] [self] [$commonStrings jget PROCESS]
        [$startingCurrentSongSound getPlayerP] start
    }
    

    method stop {} {
        my variable commonStrings
        try {
            set currentSongSound [my jget currentSongSound]
            if {[expr {$currentSongSound ne [::NoSound::getInstance]}]} {
                my jset stopped true
                ::PreLogUtil::put [jstr [[[::StringMaker new] append [my jget ENDING]] append [$currentSongSound getResource]]] [self] [$commonStrings jget PROCESS]
                [$currentSongSound getPlayerP] stop
            }
            [my jget timeDelayHelper] setStartTime 0
            ::PreLogUtil::put [jstr [[[::StringMaker new] append [$commonStrings jget END]] append [[::StringUtil::getInstance] toString1 $currentSongSound]]] [self] [$commonStrings jget END]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set resource [[::StringUtil::getInstance] jget EMPTY_STRING]
            if {[expr {[my jget currentSongSound] ne [::NoSound::getInstance]}]} {
                set resource [[my jget currentSongSound] getResource]
            }
            ::PreLogUtil::putOE [string cat [$commonStrings jget EXCEPTION_LABEL] $resource] [self] [$commonStrings jget END] $e
        }
    }
}
jregisterclass {org.allbinary.media.audio.music.MusicManager} ::MusicManager

namespace eval ::MusicManager {
}

#Handle Media ending for Avian
if {[info object isa class ::MusicManager_MusicManagerPlayerListener]} {
    oo::define ::MusicManager_MusicManagerPlayerListener superclass ::JObject
} else {
oo::class create ::MusicManager_MusicManagerPlayerListener {
    superclass ::JObject
}
}

oo::define ::MusicManager_MusicManagerPlayerListener {
    method initDefaults_MusicManager_MusicManagerPlayerListener {} {
        my variable jouter musicManager
        set jouter {}
        set musicManager {}
    }
    method initFields_MusicManager_MusicManagerPlayerListener {} {
            
            
        return
    }
        
    constructor {jouter musicManager} {
        my initDefaults_MusicManager_MusicManagerPlayerListener
        next
            my jset jouter $jouter
            my jset musicManager $musicManager
        }
        

        method playerUpdate {player event eventData} {
        my variable musicManager
            ::PreLogUtil::put $event [self] [[$musicManager jget commonStrings] jget PROCESS]
            if {[expr {[expr {[expr {$event eq [::PlayerListener::staticGet_END_OF_MEDIA]}] || [expr {$event eq [::PlayerListener::staticGet_STOPPED]}]}] || [expr {$event eq [::PlayerListener::staticGet_CLOSED]}]}]} {
                $musicManager reset
            }
        }
}
jregisterclass {org.allbinary.media.audio.music.MusicManager_MusicManagerPlayerListener} ::MusicManager_MusicManagerPlayerListener {::PlayerListener}

namespace eval ::MusicManager_MusicManagerPlayerListener {
    proc staticGet_STARTED {} {::PlayerListener::staticGet_STARTED}
    proc staticGet_STOPPED {} {::PlayerListener::staticGet_STOPPED}
    proc staticGet_END_OF_MEDIA {} {::PlayerListener::staticGet_END_OF_MEDIA}
    proc staticGet_DURATION_UPDATED {} {::PlayerListener::staticGet_DURATION_UPDATED}
    proc staticGet_DEVICE_UNAVAILABLE {} {::PlayerListener::staticGet_DEVICE_UNAVAILABLE}
    proc staticGet_DEVICE_AVAILABLE {} {::PlayerListener::staticGet_DEVICE_AVAILABLE}
    proc staticGet_VOLUME_CHANGED {} {::PlayerListener::staticGet_VOLUME_CHANGED}
    proc staticGet_ERROR {} {::PlayerListener::staticGet_ERROR}
    proc staticGet_CLOSED {} {::PlayerListener::staticGet_CLOSED}
}


