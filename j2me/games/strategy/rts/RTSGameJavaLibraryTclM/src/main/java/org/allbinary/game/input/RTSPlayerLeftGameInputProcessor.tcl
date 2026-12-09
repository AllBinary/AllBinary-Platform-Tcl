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

if {[info object isa class ::RTSPlayerLeftGameInputProcessor]} {
    oo::define ::RTSPlayerLeftGameInputProcessor superclass ::RTSPlayerGameInputProcessor
} else {
oo::class create ::RTSPlayerLeftGameInputProcessor {
    superclass ::RTSPlayerGameInputProcessor
}
}

oo::define ::RTSPlayerLeftGameInputProcessor {
    method initDefaults_RTSPlayerLeftGameInputProcessor {} {
    }
    method initFields_RTSPlayerLeftGameInputProcessor {} {
        return
    }
    
    constructor {rtsPlayerGameInput} {
        my initDefaults_RTSPlayerLeftGameInputProcessor
        next $rtsPlayerGameInput
        my initFields_RTSPlayerLeftGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget rtsPlayerGameInput] left
    }
}
jregisterclass {org.allbinary.game.input.RTSPlayerLeftGameInputProcessor} ::RTSPlayerLeftGameInputProcessor

namespace eval ::RTSPlayerLeftGameInputProcessor {
}


