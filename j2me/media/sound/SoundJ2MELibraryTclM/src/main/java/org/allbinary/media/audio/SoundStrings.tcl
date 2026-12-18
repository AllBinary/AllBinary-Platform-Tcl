# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::SoundStrings]} {
    oo::define ::SoundStrings superclass ::JObject
} else {
oo::class create ::SoundStrings {
    superclass ::JObject
}
}

oo::define ::SoundStrings {
    method initDefaults_SoundStrings {} {
        my variable STOP_ALL CLOSE_ALL SOUND INIT_SOUND STOPPING_SOUND CLOSING_SOUND
        set STOP_ALL {}
        set CLOSE_ALL {}
        set SOUND {}
        set INIT_SOUND {}
        set STOPPING_SOUND {}
        set CLOSING_SOUND {}
    }
    method initFields_SoundStrings {} {
        my jset STOP_ALL "stopAll"
        my jset CLOSE_ALL "closeAll"
        my jset SOUND " Sound: "
        my jset INIT_SOUND "Initializing Sound: "
        my jset STOPPING_SOUND "Stopping Sound: "
        my jset CLOSING_SOUND "Closing Sound: "
        return
    }

    constructor {} {
        my initDefaults_SoundStrings
        next
        my initFields_SoundStrings
    }
    
}
jregisterclass {org.allbinary.media.audio.SoundStrings} ::SoundStrings

namespace eval ::SoundStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SoundStrings new]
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
        return [::SoundStrings::staticGet_instance]
    }
}


