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
# package org.allbinary.media.audio.music

if {[info object isa class ::MusicStrings]} {
    oo::define ::MusicStrings superclass ::JObject
} else {
oo::class create ::MusicStrings {
    superclass ::JObject
}
}

oo::define ::MusicStrings {
    method initDefaults_MusicStrings {} {
        my variable SONG_EXTRA LEFT_VOLUME RIGHT_VOLUME
        set SONG_EXTRA {}
        set LEFT_VOLUME {}
        set RIGHT_VOLUME {}
    }
    method initFields_MusicStrings {} {
        my jset SONG_EXTRA "SONG"
        my jset LEFT_VOLUME "LEFT_VOLUME"
        my jset RIGHT_VOLUME "RIGHT_VOLUME"
        return
    }

    constructor {} {
        my initDefaults_MusicStrings
        next
        my initFields_MusicStrings
    }
    
}
jregisterclass {org.allbinary.media.audio.music.MusicStrings} ::MusicStrings

namespace eval ::MusicStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MusicStrings new]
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
        return [::MusicStrings::staticGet_instance]
    }
}


