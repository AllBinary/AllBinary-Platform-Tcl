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
# package org.allbinary.media.audio.music

if {[info object isa class ::BaseMusicService]} {
    oo::define ::BaseMusicService superclass ::JObject
} else {
oo::class create ::BaseMusicService {
    superclass ::JObject
}
}

oo::define ::BaseMusicService {
    method initDefaults_BaseMusicService {} {
    }
    method initFields_BaseMusicService {} {
        return
    }

    constructor {} {
        my initDefaults_BaseMusicService
        next
        my initFields_BaseMusicService
    }
}
jregisterclass {org.allbinary.media.audio.music.BaseMusicService} ::BaseMusicService

namespace eval ::BaseMusicService {
}


