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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseMusicService}

if {[info object isa class ::MusicService]} {
    oo::define ::MusicService superclass ::BaseMusicService
} else {
oo::class create ::MusicService {
    superclass ::BaseMusicService
}
}

oo::define ::MusicService {
    method initDefaults_MusicService {} {
    }
    method initFields_MusicService {} {
        return
    }

    constructor {} {
        my initDefaults_MusicService
        next
        my initFields_MusicService
    }
}
jregisterclass {org.allbinary.media.audio.music.MusicService} ::MusicService

namespace eval ::MusicService {
}


