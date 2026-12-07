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

if {[info object isa class ::PCClipWavPlayer]} {
    oo::define ::PCClipWavPlayer superclass ::BasicPlayer
} else {
oo::class create ::PCClipWavPlayer {
    superclass ::BasicPlayer
}
}

oo::define ::PCClipWavPlayer {
    method initDefaults_PCClipWavPlayer {} {
        my jset logUtil {}
        my jset audioInputStream {}
        my jset clip {}
    }
    method initFields_PCClipWavPlayer {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {inputStream} {
        my initDefaults_PCClipWavPlayer
        next
        my initFields_PCClipWavPlayer
        set audioInputStream [::AudioInputStream new [::ByteArrayInputStream new [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY]] [::NullAudioFormat::staticGet_NULL_AUDIO_FORMAT] 0]
        set clip [::NullClip new]
        try {
            set audioInputStream [::AudioSystem::getAudioInputStream $inputStream]
            set clip [my create $audioInputStream]
            if {[expr {$clip eq {}}]} {
                [my jget logUtil] put "Clip was null" [self] [[my jget commonStrings] jget CONSTRUCTOR] [jexception Exception {}]
                ::error [jexception RuntimeException {}]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
        }
        my jset audioInputStream $audioInputStream
        my jset clip $clip
    }
    

    method close {} {
        [::MusicThreadPool::getInstance] runTask [apply {{jbase args} {set jo [$jbase new {*}$args]; oo::objdefine $jo {
            

            method run {} {
                try {
                    my close2
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
                }
            }
        }; return $jo}} ::ARunnable]
    }
    

    method close2 {} {
        [my jget clip] drain
        [my jget clip] flush
        [my jget clip] close
    }
    

    method getContentType {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method start {} {
        [::MusicThreadPool::getInstance] runTask [apply {{jbase args} {set jo [$jbase new {*}$args]; oo::objdefine $jo {
            

            method run {} {
                try {
                    my start2
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
                }
            }
        }; return $jo}} ::ARunnable]
    }
    

    method start2 {} {
        [my jget clip] setFramePosition 0
        [my jget clip] loop [my getLoopCount]
        [my jget clip] start
        next
    }
    

    method create {audioInputStream} {
        set clip [::AudioSystem::getClip]
        $clip addLineListener [self]
        $clip open $audioInputStream
        return $clip
    }
    

    method stop {} {
        [::MusicThreadPool::getInstance] runTask [apply {{jbase args} {set jo [$jbase new {*}$args]; oo::objdefine $jo {
            

            method run {} {
                try {
                    my stop2
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
                }
            }
        }; return $jo}} ::ARunnable]
    }
    

    method stop2 {} {
        [my jget clip] stop
        next
    }
    
    method getControl {args} {
        if {[llength $args] == 1} {
            lassign $args controlType
        return [::NullControl new]
            return
        }
        return [next {*}$args]
    }
    

    method getControls {} {
        return [jarray 0 {} {ClassOrInterfaceType}]
    }
    

    method setVolume {leftVolume rightVolume} {
        my setVolumeF [expr {[expr {double($leftVolume)}] / 100.0}]
    }
    

    method getVolume {} {
        set masterGainFloatControl [[my jget clip] getControl [[::FloatControl::staticGet_Type] jget MASTER_GAIN]]
        return [expr {double([expr {pow(10.0, [expr {[$masterGainFloatControl getValue] / 20.0}])}])}]
    }
    

    method setVolumeF {volume} {
        if {[expr {[expr {$volume < 0.0}] || [expr {$volume > 1.0}]}]} {
            ::error [jexception IllegalArgumentException [string cat "Volume: " [jstr $volume]]]
        }
        set masterGainFloatControl [[my jget clip] getControl [[::FloatControl::staticGet_Type] jget MASTER_GAIN]]
        $masterGainFloatControl setValue [expr {20.0 * [expr {double([expr {log10($volume)}])}]}]
    }
    

    method getDuration {} {
        return [jdiv [[my jget clip] getMicrosecondLength] 1000]
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args event
        if {[[$event getType] equals [[::LineEvent::staticGet_Type] jget STOP]]} {
            set size [[my jget listenersList] size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set listener [[my jget listenersList] get $size]
                $listener playerUpdate [self] [::PlayerListener::staticGet_END_OF_MEDIA] {}
            }
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.media.audio.PCClipWavPlayer} ::PCClipWavPlayer

namespace eval ::PCClipWavPlayer {
}


