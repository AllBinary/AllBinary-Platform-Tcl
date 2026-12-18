# Generated Code Do Not Modify
# package org.allbinary.media.audio

if {[info object isa class ::AndroidMediaPlayerWrapperListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener superclass ::JObject
} else {
oo::class create ::AndroidMediaPlayerWrapperListener {
    superclass ::JObject
}
}

oo::define ::AndroidMediaPlayerWrapperListener {
    method initDefaults_AndroidMediaPlayerWrapperListener {} {
        my variable logUtil commonStrings androidMediaPlayerWrapper mOnBufferingUpdateListener mOnPreparedListener mOnErrorListener mOnCompletionListener
        set logUtil {}
        set commonStrings {}
        set androidMediaPlayerWrapper {}
        set mOnBufferingUpdateListener {}
        set mOnPreparedListener {}
        set mOnErrorListener {}
        set mOnCompletionListener {}
    }
    method initFields_AndroidMediaPlayerWrapperListener {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset androidMediaPlayerWrapper [::AndroidMediaPlayerWrapper::staticGet_NULL_ANDROID_MEDIA_PLAYER_WRAPPER]
        my jset mOnBufferingUpdateListener [::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener new [self] [self]]
        my jset mOnPreparedListener [::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener new [self] [self]]
        my jset mOnErrorListener [::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener new [self] [self]]
        my jset mOnCompletionListener [::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener new [self] [self]]
        return
    }
    
    constructor {androidMediaPlayerWrapper} {
        my initDefaults_AndroidMediaPlayerWrapperListener
        next
        my initFields_AndroidMediaPlayerWrapperListener
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            my jset androidMediaPlayerWrapper $androidMediaPlayerWrapper
            set mediaPlayer [$androidMediaPlayerWrapper getMediaPlayer]
            $mediaPlayer setOnCompletionListener [my jget mOnCompletionListener]
            $mediaPlayer setOnBufferingUpdateListener [my jget mOnBufferingUpdateListener]
            $mediaPlayer setOnPreparedListener [my jget mOnPreparedListener]
            $mediaPlayer setOnErrorListener [my jget mOnErrorListener]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
        }
    }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener} ::AndroidMediaPlayerWrapperListener

namespace eval ::AndroidMediaPlayerWrapperListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener superclass ::JObject
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {
    superclass ::JObject
}
}

oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {} {
        my variable jouter
        set jouter {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {} {
            
        return
    }
        

        method onBufferingUpdate {mediaPlayer i} {
        }
        
    constructor {jouter} {
        my initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener} ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {::MediaPlayer_OnBufferingUpdateListener}

namespace eval ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener superclass ::JObject
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {
    superclass ::JObject
}
}

oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {} {
        my variable jouter
        set jouter {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {} {
            
        return
    }
        

        method onPrepared {mp} {
        }
        
    constructor {jouter} {
        my initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener} ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {::MediaPlayer_OnPreparedListener}

namespace eval ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener superclass ::JObject
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {
    superclass ::JObject
}
}

oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {} {
        my variable jouter
        set jouter {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {} {
            
        return
    }
        

        method onError {mp what extra} {
            return false
        }
        
    constructor {jouter} {
        my initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener} ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {::MediaPlayer_OnErrorListener}

namespace eval ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener superclass ::JObject
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {
    superclass ::JObject
}
}

oo::define ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {} {
        my variable jouter
        set jouter {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {} {
            
        return
    }
        

        method onCompletion {mp} {
        }
        
    constructor {jouter} {
        my initDefaults_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener} ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {::MediaPlayer_OnCompletionListener}

namespace eval ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener {
    superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener
}
}

oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener {} {
        my variable jouter ON_BUFFERING_UPDATE androidMediaPlayerWrapperListener
        set jouter {}
        set ON_BUFFERING_UPDATE {}
        set androidMediaPlayerWrapperListener {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener {} {
            
            my jset ON_BUFFERING_UPDATE "onBufferingUpdate()"
            
        return
    }
        
    constructor {jouter androidMediaPlayerWrapperListener} {
        my initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener
            next $jouter
            my initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener
            my jset jouter $jouter
            my jset androidMediaPlayerWrapperListener $androidMediaPlayerWrapperListener
        }
        

        method onBufferingUpdate {mediaPlayer i} {
            set logUtil [::LogUtil::getInstance]
            $logUtil putF [jstr [[[[::StringMaker new] append "Update buffer: "] appendint $i] append "%"]] [self] [my jget ON_BUFFERING_UPDATE]
            [[my jget androidMediaPlayerWrapperListener] jget androidMediaPlayerWrapper] update [::PlayerListener::staticGet_DEVICE_UNAVAILABLE]
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener} ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener

namespace eval ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener {
    superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener
}
}

oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener {} {
        my variable jouter ON_PREPARE androidMediaPlayerWrapperListener
        set jouter {}
        set ON_PREPARE {}
        set androidMediaPlayerWrapperListener {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener {} {
            
            my jset ON_PREPARE "onPrepare()"
            
        return
    }
        
    constructor {jouter androidMediaPlayerWrapperListener} {
        my initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener
            next $jouter
            my initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener
            my jset jouter $jouter
            my jset androidMediaPlayerWrapperListener $androidMediaPlayerWrapperListener
        }
        

        method onPrepared {mp} {
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil putF [$commonStrings jget START] [self] [my jget ON_PREPARE]
            [[my jget androidMediaPlayerWrapperListener] jget androidMediaPlayerWrapper] update [::PlayerListener::staticGet_DEVICE_AVAILABLE]
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener} ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener

namespace eval ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener {
    superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener
}
}

oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener {} {
        my variable jouter ON_ERROR androidMediaPlayerWrapperListener
        set jouter {}
        set ON_ERROR {}
        set androidMediaPlayerWrapperListener {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener {} {
            
            my jset ON_ERROR "onError()"
            
        return
    }
        
    constructor {jouter androidMediaPlayerWrapperListener} {
        my initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener
            next $jouter
            my initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener
            my jset jouter $jouter
            my jset androidMediaPlayerWrapperListener $androidMediaPlayerWrapperListener
        }
        

        method onError {mp what extra} {
            set logUtil [::LogUtil::getInstance]
            $logUtil putF [jstr [[[[[[::StringMaker new] append [[::CommonLabels::getInstance] jget START_LABEL]] append "What: "] appendint $what] append " Extra: "] appendint $extra]] [self] [my jget ON_ERROR]
            [[my jget androidMediaPlayerWrapperListener] jget androidMediaPlayerWrapper] update [::PlayerListener::staticGet_ERROR]
            return true
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener} ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener

namespace eval ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener {
}

if {[info object isa class ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener]} {
    oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener
} else {
oo::class create ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener {
    superclass ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener
}
}

oo::define ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener {
    method initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener {} {
        my variable jouter ON_COMPLETE androidMediaPlayerWrapperListener
        set jouter {}
        set ON_COMPLETE {}
        set androidMediaPlayerWrapperListener {}
    }
    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener {} {
            
            my jset ON_COMPLETE "onComplete()"
            
        return
    }
        
    constructor {jouter androidMediaPlayerWrapperListener} {
        my initDefaults_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener
            next $jouter
            my initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener
            my jset jouter $jouter
            my jset androidMediaPlayerWrapperListener $androidMediaPlayerWrapperListener
        }
        

        method onCompletion {mp} {
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil putF [$commonStrings jget START] [self] [my jget ON_COMPLETE]
            [[my jget androidMediaPlayerWrapperListener] jget androidMediaPlayerWrapper] update [::PlayerListener::staticGet_END_OF_MEDIA]
        }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener} ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener

namespace eval ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener {
}


