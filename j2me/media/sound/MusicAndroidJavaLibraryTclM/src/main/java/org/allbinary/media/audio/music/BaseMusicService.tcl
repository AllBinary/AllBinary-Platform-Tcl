# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Service ::ARunnable}

if {[info object isa class ::BaseMusicService]} {
    oo::define ::BaseMusicService superclass ::Service
} else {
oo::class create ::BaseMusicService {
    superclass ::Service
}
}

oo::define ::BaseMusicService {
    method initDefaults_BaseMusicService {} {
        my variable logUtil commonStrings commonStateStrings ALREADY_PLAYING WAITING_FOR_MUSIC_TO_END player songId leftVolume rightVolume
        set logUtil {}
        set commonStrings {}
        set commonStateStrings {}
        set ALREADY_PLAYING {}
        set WAITING_FOR_MUSIC_TO_END {}
        set player {}
        set songId 0
        set leftVolume 0
        set rightVolume 0
    }
    method initFields_BaseMusicService {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonStateStrings [::CommonStateStrings::getInstance]
        my jset ALREADY_PLAYING "This is one song per music service"
        my jset WAITING_FOR_MUSIC_TO_END "Waiting for music to end"
        my jset player [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]
        my jset songId [expr {-1}]
        my jset leftVolume [expr {-1}]
        my jset rightVolume [expr {-1}]
        return
    }

    constructor {} {
        my initDefaults_BaseMusicService
        next
        my initFields_BaseMusicService
    }
    

    method onBind {intent} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStateStrings] jget BIND]
        return {}
    }
    

    method onCreate {} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStateStrings] jget CREATE]
    }
    

    method onDestroy {} {
        my variable logUtil commonStrings commonStateStrings player
        $logUtil putF [$commonStrings jget START] [self] [$commonStateStrings jget DESTROY]
        if {[expr {$player ne [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]}]} {
            $logUtil putF [$commonStrings jget START] [self] [$commonStateStrings jget PAUSE]
            $player stop
            $player reset
            $player release
        }
    }
    

    method pause {} {
        my variable player
        if {[expr {$player ne [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]}]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStateStrings] jget PAUSE]
            $player pause
        }
    }
    

    method resume {} {
        my variable player
        if {[expr {[expr {$player ne [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]}] && [expr {![$player isPlaying]}]}]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStateStrings] jget RESUME]
            $player start
        }
    }
    

    method start {} {
        my variable player
        my jset player [::MediaPlayer::create [self] [my jget songId]]
        $player setVolume [expr {[expr {double([my jget leftVolume])}] / 100.0}] [expr {[expr {double([my jget rightVolume])}] / 100.0}]
        $player setLooping false
        $player start
    }
    

    method onStart {intent startid} {
        my onStartCommandIntent $intent
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStateStrings] jget START]
    }
    

    method onStartCommand {intent flags startId} {
        my onStartCommandIntent $intent
        return [::Service::staticGet_START_STICKY]
    }
    

    method onStartCommandIntent {intent} {
        my variable logUtil commonStateStrings songId
        $logUtil putF [[my jget commonStrings] jget START] [self] [$commonStateStrings jget ON_START_COMMAND]
        set musicStrings [::MusicStrings::getInstance]
        if {[expr {$intent ne {}}]} {
            set command [$intent getIntExtra [$commonStateStrings jget ON_START_COMMAND] [expr {-1}]]
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget COMMAND_LABEL] [jstr $command]] [self] [$commonStateStrings jget ON_START_COMMAND]
            if {[expr {$command == 1}]} {
                my pause
                return
            } elseif {[expr {$command == 2}]} {
                my resume
                return
            } else {
                my jset songId [$intent getIntExtra [$musicStrings jget SONG_EXTRA] [expr {-1}]]
                my jset leftVolume [$intent getIntExtra [$musicStrings jget LEFT_VOLUME] [expr {-1}]]
                my jset rightVolume [$intent getIntExtra [$musicStrings jget RIGHT_VOLUME] [expr {-1}]]
            }
        } else {
            ::error [jexception RuntimeException "Started service without intent"]
        }
        if {[expr {$songId != [expr {-1}]}]} {
            ::System::gc
            if {[expr {[expr {[my jget player] ne [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]}] && [[my jget player] isPlaying]}]} {
                set player [my jget player]
                $logUtil putF [my jget ALREADY_PLAYING] [self] [$commonStateStrings jget ON_START_COMMAND]
                set runnable [::BaseMusicService_MusicRunnable new [self] $player $intent]
                set thread [::Thread new $runnable]
                $thread start
                return
            }
            my start
        }
    }
}
jregisterclass {org.allbinary.media.audio.music.BaseMusicService} ::BaseMusicService

namespace eval ::BaseMusicService {
}

#A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
if {[info object isa class ::BaseMusicService_MusicRunnable]} {
    oo::define ::BaseMusicService_MusicRunnable superclass ::ARunnable
} else {
oo::class create ::BaseMusicService_MusicRunnable {
    superclass ::ARunnable
}
}

oo::define ::BaseMusicService_MusicRunnable {
    method initDefaults_BaseMusicService_MusicRunnable {} {
        my variable baseMusicService player intent
        set baseMusicService {}
        set player {}
        set intent {}
    }
    method initFields_BaseMusicService_MusicRunnable {} {
            
            
            
        return
    }
        
    constructor {baseMusicService player intent} {
        my initDefaults_BaseMusicService_MusicRunnable
        next
            my jset baseMusicService $baseMusicService
            my jset player $player
            my jset intent $intent
        }
        

        method run {} {
        my variable baseMusicService
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            set commonStateStrings [::CommonStateStrings::getInstance]
            try {
                while {[[my jget player] isPlaying]} {
                    $logUtil putF [$baseMusicService jget WAITING_FOR_MUSIC_TO_END] [self] [$commonStateStrings jget ON_START_COMMAND]
                    ::Thread::sleep 1200
                }
                $baseMusicService onStartCommandIntent [my jget intent]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStateStrings jget ON_START_COMMAND] $e
            }
        }
}
jregisterclass {org.allbinary.media.audio.music.BaseMusicService_MusicRunnable} ::BaseMusicService_MusicRunnable

namespace eval ::BaseMusicService_MusicRunnable {
}


