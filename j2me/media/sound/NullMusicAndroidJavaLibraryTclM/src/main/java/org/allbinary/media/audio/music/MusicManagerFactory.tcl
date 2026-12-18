# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::MusicManagerFactory]} {
    oo::define ::MusicManagerFactory superclass ::JObject
} else {
oo::class create ::MusicManagerFactory {
    superclass ::JObject
}
}

oo::define ::MusicManagerFactory {
    method initDefaults_MusicManagerFactory {} {
    }
    method initFields_MusicManagerFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.media.audio.music.MusicManagerFactory} ::MusicManagerFactory

namespace eval ::MusicManagerFactory {
    proc createMusicManager {soundList} {
        return [::MusicManager new {::MusicService} $soundList]
    }
}


