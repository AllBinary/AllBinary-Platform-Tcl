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

if {[info object isa class ::MediaPlayerUtil]} {
    oo::define ::MediaPlayerUtil superclass ::JObject
} else {
oo::class create ::MediaPlayerUtil {
    superclass ::JObject
}
}

oo::define ::MediaPlayerUtil {
    method initDefaults_MediaPlayerUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_MediaPlayerUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_MediaPlayerUtil
        next
        my initFields_MediaPlayerUtil
    }
    
    

    method waitForMediaPlayer {mediaPlayer} {
        set MESSAGE "Not Stopped Waiting"
        set METHOD_NAME "wait"
        set index 0
        while {[expr {[$mediaPlayer isPlaying] && [expr {$index < 50}]}]} {
            [my jget logUtil] putF $MESSAGE [self] $METHOD_NAME
            ::Thread::sleep 100
            jpostincr index 1
        }
    }
}
jregisterclass {org.allbinary.media.audio.MediaPlayerUtil} ::MediaPlayerUtil

namespace eval ::MediaPlayerUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MediaPlayerUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::MediaPlayerUtil::staticGet_instance]
    }
}


