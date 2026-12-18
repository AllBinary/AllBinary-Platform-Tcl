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
# package org.allbinary.game.displayable.canvas

if {[info object isa class ::GameRunnable]} {
    oo::define ::GameRunnable superclass ::JObject
} else {
oo::class create ::GameRunnable {
    superclass ::JObject
}
}

oo::define ::GameRunnable {
    method initDefaults_GameRunnable {} {
        my variable WAIT FAST waitInMillis
        set WAIT 0
        set FAST 0
        set waitInMillis 0
    }
    method initFields_GameRunnable {} {
        my jset WAIT 240
        my jset FAST 60
        my jset waitInMillis [my jget WAIT]
        return
    }
    
    constructor {} {
        my initDefaults_GameRunnable
        next
        my initFields_GameRunnable
    }
    

    method run {} {
        [::DisplayInfoSingleton::getInstance] process
    }
    

    method processLoopSleep {} {
        ::Thread::sleep [my jget waitInMillis]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameRunnable} ::GameRunnable {::Runnable}

namespace eval ::GameRunnable {
}


