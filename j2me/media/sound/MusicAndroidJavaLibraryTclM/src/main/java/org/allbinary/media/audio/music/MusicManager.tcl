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
        my variable PLAY FOR commonStrings musicStrings commonStateStrings basicArrayListUtil resourceUtil androidServicesUtil gameTickTimeDelayHelper timeDelayHelper timeDelayHelper2 songList currentSongSound nextSongSound leftVolume rightVolume musicServiceClass currentIntent
        set PLAY {}
        set FOR {}
        set commonStrings {}
        set musicStrings {}
        set commonStateStrings {}
        set basicArrayListUtil {}
        set resourceUtil {}
        set androidServicesUtil {}
        set gameTickTimeDelayHelper {}
        set timeDelayHelper {}
        set timeDelayHelper2 {}
        set songList {}
        set currentSongSound {}
        set nextSongSound {}
        set leftVolume 0
        set rightVolume 0
        set musicServiceClass {}
        set currentIntent {}
    }
    method initFields_MusicManager {} {
        my jset PLAY "Play "
        my jset FOR " for: "
        my jset commonStrings [::CommonStrings::getInstance]
        my jset musicStrings [::MusicStrings::getInstance]
        my jset commonStateStrings [::CommonStateStrings::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        my jset resourceUtil [::ResourceUtil::getInstance]
        my jset androidServicesUtil [::AndroidServicesUtil::getInstance]
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        my jset timeDelayHelper [::TimeDelayHelper new 0]
        my jset timeDelayHelper2 [::TimeDelayHelper new 1200]
        
        my jset currentSongSound [::NoSound::getInstance]
        my jset nextSongSound [::NoSound::getInstance]
        my jset leftVolume 100
        my jset rightVolume 100
        
        
        return
    }
    
    constructor {musicServiceClass songList} {
        my initDefaults_MusicManager
        next
        my initFields_MusicManager
        ::PreLogUtil::put [string cat [[my jget commonStateStrings] jget CONTEXT] [jstr [[my jget resourceUtil] getContext]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset musicServiceClass $musicServiceClass
        my jset currentIntent [::Intent new [[my jget resourceUtil] getContext] $musicServiceClass]
        my jset songList $songList
    }
    

    method nextSong {nextSongSound leftVolume rightVolume} {
        if {[expr {$nextSongSound eq {}}]} {
            set nextSongSound [::NoSound::getInstance]
        }
        my jset nextSongSound $nextSongSound
        my jset leftVolume $leftVolume
        my jset rightVolume $rightVolume
        my reset
    }
    

    method reset {} {
        [my jget timeDelayHelper] jset delay 0
    }
    

    method process {} {
        my variable gameTickTimeDelayHelper
        if {[expr {[[my jget songList] size] == 0}]} {
            return
        }
        if {[[my jget timeDelayHelper] isTime [$gameTickTimeDelayHelper jget startTime]]} {
            my startNewSong
            return
        }
        if {[[my jget timeDelayHelper2] isTime [$gameTickTimeDelayHelper jget startTime]]} {
            if {[[my jget androidServicesUtil] isServiceRunning [[my jget musicServiceClass] getName]]} {
            } else {
                my startNewSong
            }
        }
    }
    

    method show {} {
        my variable songList
        for {set index [$songList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set sound [$songList get $index]
            set duration [$sound getDuration]
            ::PreLogUtil::put [jstr [[[[[::StringMaker new] append [my jget PLAY]] append [$sound getResource]] append [my jget FOR]] appendlong $duration]] [self] [[my jget commonStrings] jget PROCESS]
        }
    }
    

    method startNewSong {} {
        my variable commonStrings musicStrings resourceUtil currentSongSound nextSongSound currentIntent
        try {
            [$resourceUtil getContext] stopService $currentIntent
            if {[expr {$nextSongSound eq [::NoSound::getInstance]}]} {
                my jset currentSongSound [[my jget basicArrayListUtil] getRandom [my jget songList]]
            } else {
                my jset currentSongSound $nextSongSound
                my jset nextSongSound [::NoSound::getInstance]
            }
            set duration [$currentSongSound getDuration]
            ::PreLogUtil::put [jstr [[[[[::StringMaker new] append [my jget PLAY]] append [$currentSongSound getResource]] append [my jget FOR]] appendlong $duration]] [self] [$commonStrings jget PROCESS]
            [my jget timeDelayHelper] jset delay [jint $duration]
            $currentIntent putExtra [$musicStrings jget SONG_EXTRA] [junbox [$resourceUtil getResourceId [$currentSongSound getResource]] intValue]
            $currentIntent putExtra [$musicStrings jget LEFT_VOLUME] [my jget leftVolume]
            $currentIntent putExtra [$musicStrings jget RIGHT_VOLUME] [my jget rightVolume]
            [$resourceUtil getContext] startService $currentIntent
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set resource [[::StringUtil::getInstance] jget EMPTY_STRING]
            if {[expr {$currentSongSound ne {}}]} {
                set resource [$currentSongSound getResource]
            }
            ::PreLogUtil::putOE [string cat [$commonStrings jget EXCEPTION_LABEL] $resource] [self] [$commonStrings jget PROCESS] $e
        }
    }
    

    method stop {} {
        [[my jget resourceUtil] getContext] stopService [my jget currentIntent]
    }
    
    
}
jregisterclass {org.allbinary.media.audio.music.MusicManager} ::MusicManager

namespace eval ::MusicManager {
    proc pause {activity musicServiceClass} {
        set commonStateStrings [::CommonStateStrings::getInstance]
        set musicPauseIntent [::Intent new $activity $musicServiceClass]
        $musicPauseIntent putExtra [$commonStateStrings jget ON_START_COMMAND] 1
        $activity startService $musicPauseIntent
    }
    proc resume {activity musicServiceClass} {
        if {[[::AndroidServicesUtil::getInstance] isServiceRunning [$musicServiceClass getName]]} {
            set commonStateStrings [::CommonStateStrings::getInstance]
            set musicResumeIntent [::Intent new $activity $musicServiceClass]
            $musicResumeIntent putExtra [$commonStateStrings jget ON_START_COMMAND] 2
            $activity startService $musicResumeIntent
        }
    }
}


