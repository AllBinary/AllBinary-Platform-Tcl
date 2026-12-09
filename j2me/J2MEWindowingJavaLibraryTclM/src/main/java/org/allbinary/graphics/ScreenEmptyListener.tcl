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

if {[info object isa class ::ScreenEmptyListener]} {
    oo::define ::ScreenEmptyListener superclass ::JObject
} else {
oo::class create ::ScreenEmptyListener {
    superclass ::JObject
}
}

oo::define ::ScreenEmptyListener {
    method initDefaults_ScreenEmptyListener {} {
    }
    method initFields_ScreenEmptyListener {} {
        return
    }

    constructor {} {
        my initDefaults_ScreenEmptyListener
        next
        my initFields_ScreenEmptyListener
    }
    

    method onFullScreen {isFullScreen} {
    }
    

    method onFullScreenDisplay {} {
    }
}
jregisterclass {org.allbinary.graphics.ScreenEmptyListener} ::ScreenEmptyListener {::ScreenListenerInterface}

namespace eval ::ScreenEmptyListener {
}


