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

if {[info object isa class ::NullAudioFormat]} {
    oo::define ::NullAudioFormat superclass ::JObject
} else {
oo::class create ::NullAudioFormat {
    superclass ::JObject
}
}

oo::define ::NullAudioFormat {
    method initDefaults_NullAudioFormat {} {
    }
    method initFields_NullAudioFormat {} {
        return
    }

    constructor {} {
        my initDefaults_NullAudioFormat
        next
        my initFields_NullAudioFormat
    }
}
jregisterclass {org.allbinary.media.audio.NullAudioFormat} ::NullAudioFormat

namespace eval ::NullAudioFormat {
    variable NULL_AUDIO_FORMATValue {}
    variable NULL_AUDIO_FORMATSet 0
    proc staticGet_NULL_AUDIO_FORMAT {} {
        variable NULL_AUDIO_FORMATValue
        variable NULL_AUDIO_FORMATSet
        if {!$NULL_AUDIO_FORMATSet} {
            set NULL_AUDIO_FORMATSet 1
            set NULL_AUDIO_FORMATValue [::AudioFormat new [[::AudioFormat::staticGet_Encoding] jget PCM_UNSIGNED] 0.0 0 0 0 0.0 false]
        }
        return $NULL_AUDIO_FORMATValue
    }
    proc staticSet_NULL_AUDIO_FORMAT {value} {
        variable NULL_AUDIO_FORMATValue
        variable NULL_AUDIO_FORMATSet
        set NULL_AUDIO_FORMATSet 1
        set NULL_AUDIO_FORMATValue $value
    }
}


