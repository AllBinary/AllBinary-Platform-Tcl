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
# package org.allbinary.graphics

if {[info object isa class ::ScreenCapture]} {
    oo::define ::ScreenCapture superclass ::JObject
} else {
oo::class create ::ScreenCapture {
    superclass ::JObject
}
}

oo::define ::ScreenCapture {
    method initDefaults_ScreenCapture {} {
    }
    method initFields_ScreenCapture {} {
        return
    }

    constructor {} {
        my initDefaults_ScreenCapture
        next
        my initFields_ScreenCapture
    }
    

    method saveFrame {} {
    }
    

    method startRecording {} {
    }
    

    method endRecording {} {
    }
}
jregisterclass {org.allbinary.graphics.ScreenCapture} ::ScreenCapture

namespace eval ::ScreenCapture {
}


