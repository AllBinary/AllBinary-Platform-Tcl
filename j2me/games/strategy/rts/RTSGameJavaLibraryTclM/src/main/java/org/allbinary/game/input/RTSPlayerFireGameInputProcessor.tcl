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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSPlayerGameInputProcessor}

if {[info object isa class ::RTSPlayerFireGameInputProcessor]} {
    oo::define ::RTSPlayerFireGameInputProcessor superclass ::RTSPlayerGameInputProcessor
} else {
oo::class create ::RTSPlayerFireGameInputProcessor {
    superclass ::RTSPlayerGameInputProcessor
}
}

oo::define ::RTSPlayerFireGameInputProcessor {
    method initDefaults_RTSPlayerFireGameInputProcessor {} {
    }
    method initFields_RTSPlayerFireGameInputProcessor {} {
        return
    }
    
    constructor {rtsPlayerGameInput} {
        my initDefaults_RTSPlayerFireGameInputProcessor
        next $rtsPlayerGameInput
        my initFields_RTSPlayerFireGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget rtsPlayerGameInput] addForRemoval $gameKeyEvent
    }
}
jregisterclass {org.allbinary.game.input.RTSPlayerFireGameInputProcessor} ::RTSPlayerFireGameInputProcessor

namespace eval ::RTSPlayerFireGameInputProcessor {
}


