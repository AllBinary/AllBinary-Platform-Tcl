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
# package org.allbinary.game.midlet

if {[info object isa class ::DemoGameMidletState]} {
    oo::define ::DemoGameMidletState superclass ::JObject
} else {
oo::class create ::DemoGameMidletState {
    superclass ::JObject
}
}

oo::define ::DemoGameMidletState {
    method initDefaults_DemoGameMidletState {} {
    }
    method initFields_DemoGameMidletState {} {
        return
    }
    
    constructor {} {
        my initDefaults_DemoGameMidletState
        next
        my initFields_DemoGameMidletState
    }
}
jregisterclass {org.allbinary.game.midlet.DemoGameMidletState} ::DemoGameMidletState

namespace eval ::DemoGameMidletState {
}


