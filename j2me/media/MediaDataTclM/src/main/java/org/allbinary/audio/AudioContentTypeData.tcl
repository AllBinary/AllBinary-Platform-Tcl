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
# package org.allbinary.audio

if {[info object isa class ::AudioContentTypeData]} {
    oo::define ::AudioContentTypeData superclass ::JObject
} else {
oo::class create ::AudioContentTypeData {
    superclass ::JObject
}
}

oo::define ::AudioContentTypeData {
    method initDefaults_AudioContentTypeData {} {
        my jset name {}
    }
    method initFields_AudioContentTypeData {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_AudioContentTypeData
        next
        my initFields_AudioContentTypeData
        my jset name $name
    }
    

    method getName {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.audio.AudioContentTypeData} ::AudioContentTypeData

namespace eval ::AudioContentTypeData {
}


