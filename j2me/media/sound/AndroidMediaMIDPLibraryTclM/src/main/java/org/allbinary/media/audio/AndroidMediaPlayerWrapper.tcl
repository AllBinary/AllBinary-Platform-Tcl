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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicPlayer}

if {[info object isa class ::AndroidMediaPlayerWrapper]} {
    oo::define ::AndroidMediaPlayerWrapper superclass ::BasicPlayer
} else {
oo::class create ::AndroidMediaPlayerWrapper {
    superclass ::BasicPlayer
}
}

oo::define ::AndroidMediaPlayerWrapper {
    method initDefaults_AndroidMediaPlayerWrapper {} {
        my variable logUtil mediaPlayer
        set logUtil {}
        set mediaPlayer {}
    }
    method initFields_AndroidMediaPlayerWrapper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset mediaPlayer [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]
        return
    }
    
    
    constructor {resource} {
        my initDefaults_AndroidMediaPlayerWrapper
        next
        my initFields_AndroidMediaPlayerWrapper
        try {
            if {[expr {$resource eq [[::StringUtil::getInstance] jget EMPTY_STRING]}]} {
            } else {
                set resourceUtil [::ResourceUtil::getInstance]
                set mediaPlayer [::MediaPlayer::create [$resourceUtil getContext] [junbox [$resourceUtil getResourceId $resource] intValue]]
                if {[expr {$mediaPlayer eq {}}]} {
                    ::error [jexception Exception [jstr [[[[[::StringMaker new] append "Failed to create media player for: "] append $resource] append " with id: "] append [jstr [$resourceUtil getResourceId $resource]]]]]
                }
                my setMediaPlayer $mediaPlayer
                [my jget mediaPlayer] setLooping false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [string cat [[my jget commonStrings] jget EXCEPTION_LABEL] $resource] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            ::error $e
        }
    }
    

    method setLoopCount {count} {
        my variable mediaPlayer
        my [jsupermethod [self class] setLoopCount] $count
        if {[expr {[expr {$mediaPlayer ne [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]}] && [expr {$mediaPlayer ne {}}]}]} {
            if {[expr {$count == 0}]} {
                $mediaPlayer setLooping false
            } else {
            }
        }
    }
    

    method addPlayerListener {playerListener} {
        my [jsupermethod [self class] addPlayerListener] $playerListener
    }
    

    method removePlayerListener {playerListener} {
        my [jsupermethod [self class] removePlayerListener] $playerListener
    }
    

    method getState {} {
        if {[[my jget mediaPlayer] isPlaying]} {
            return [::Player::staticGet_STARTED]
        } else {
            return [::Player::staticGet_PREFETCHED]
        }
    }
    

    method close {} {
        my variable mediaPlayer
        try {
            $mediaPlayer release
            my jset mediaPlayer [::NullAndroidCanvas::staticGet_NULL_MEDIA_PLAYER]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CLOSE] $e
        }
    }
    

    method start {} {
        my variable mediaPlayer
        try {
            if {[$mediaPlayer isPlaying]} {
                $mediaPlayer pause
                $mediaPlayer seekTo 0
            }
            $mediaPlayer start
            my [jsupermethod [self class] start]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget START_METHOD_NAME] $e
        }
    }
    

    method stop {} {
        my variable mediaPlayer
        try {
            $mediaPlayer stop
            $mediaPlayer prepare
            my [jsupermethod [self class] stop]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "stop" $e
        }
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args event
        [my jget logUtil] putF [string cat "LineEvent: " $event] [self] [[my jget commonStrings] jget UPDATE]
        set size [[my jget listenersList] size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set listener [[[my jget listenersList] jget objectArray] get $index]
            $listener playerUpdate [self] $event [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
            return
        }
        return [next {*}$args]
    }
    

    method setVolume {leftVolume rightVolume} {
        [my jget mediaPlayer] setVolume [expr {[expr {double($leftVolume)}] / 100.0}] [expr {[expr {double($rightVolume)}] / 100.0}]
    }
    

    method getDuration {} {
        return [[my jget mediaPlayer] getDuration]
    }
    

    method setMediaPlayer {mediaPlayer} {
        my jset mediaPlayer $mediaPlayer
    }
    

    method getMediaPlayer {} {
        return [my jget mediaPlayer]
    }
}
jregisterclass {org.allbinary.media.audio.AndroidMediaPlayerWrapper} ::AndroidMediaPlayerWrapper

namespace eval ::AndroidMediaPlayerWrapper {
    variable NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue {}
    variable NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet 0
    proc staticGet_NULL_ANDROID_MEDIA_PLAYER_WRAPPER {} {
        variable NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue
        variable NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet
        if {!$NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet} {
            set NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet 1
            set NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue [::AndroidMediaPlayerWrapper::createPlayerWrapper]
        }
        return $NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue
    }
    proc staticSet_NULL_ANDROID_MEDIA_PLAYER_WRAPPER {value} {
        variable NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue
        variable NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet
        set NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet 1
        set NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue $value
    }
    proc createPlayerWrapper {} {
        try {
            return [::AndroidMediaPlayerWrapper new [[::StringUtil::getInstance] jget EMPTY_STRING]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error [jexception RuntimeException {}]
        }
    }
}


