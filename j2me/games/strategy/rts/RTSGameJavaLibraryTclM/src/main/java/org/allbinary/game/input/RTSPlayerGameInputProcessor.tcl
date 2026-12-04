# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameInputProcessor}

if {[info object isa class ::RTSPlayerGameInputProcessor]} {
    oo::define ::RTSPlayerGameInputProcessor superclass ::GameInputProcessor
} else {
oo::class create ::RTSPlayerGameInputProcessor {
    superclass ::GameInputProcessor
}
}

oo::define ::RTSPlayerGameInputProcessor {
    method initFields_RTSPlayerGameInputProcessor {} {
        my jset rtsPlayerGameInput {}
        
        return
    }
    

    constructor {rtsPlayerGameInput} {
        next
        my initFields_RTSPlayerGameInputProcessor
        my jset rtsPlayerGameInput $rtsPlayerGameInput
    }
}

namespace eval ::RTSPlayerGameInputProcessor {
}


