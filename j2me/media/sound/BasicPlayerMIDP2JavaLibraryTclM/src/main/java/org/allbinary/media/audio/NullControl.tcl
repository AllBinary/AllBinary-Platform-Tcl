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

if {[info object isa class ::NullControl]} {
    oo::define ::NullControl superclass ::JObject
} else {
oo::class create ::NullControl {
    superclass ::JObject
}
}

oo::define ::NullControl {
    method initDefaults_NullControl {} {
    }
    method initFields_NullControl {} {
        return
    }

    constructor {} {
        my initDefaults_NullControl
        next
        my initFields_NullControl
    }
}
jregisterclass {org.allbinary.media.audio.NullControl} ::NullControl {::Control}

namespace eval ::NullControl {
}


