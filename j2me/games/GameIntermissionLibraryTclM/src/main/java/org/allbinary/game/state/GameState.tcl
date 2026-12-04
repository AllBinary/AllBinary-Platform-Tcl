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
# package org.allbinary.game.state

if {[info object isa class ::GameState]} {
    oo::define ::GameState superclass ::JObject
} else {
oo::class create ::GameState {
    superclass ::JObject
}
}

oo::define ::GameState {
    method initFields_GameState {} {
        my jset name {}
        
        return
    }
    

    constructor {name state} {
        next
        my initFields_GameState
        my jset name $name
    }
    

    method toString {} {
        return [my jget name]
    }
}

namespace eval ::GameState {
}


