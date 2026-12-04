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

if {[info object isa class ::SelectedRTSLayersPlayerGameInputProcessor]} {
    oo::define ::SelectedRTSLayersPlayerGameInputProcessor superclass ::GameInputProcessor
} else {
oo::class create ::SelectedRTSLayersPlayerGameInputProcessor {
    superclass ::GameInputProcessor
}
}

oo::define ::SelectedRTSLayersPlayerGameInputProcessor {
    method initFields_SelectedRTSLayersPlayerGameInputProcessor {} {
        my jset selectedRTSLayersPlayerGameInput {}
        
        return
    }
    

    constructor {selectedRTSLayersPlayerGameInput} {
        next
        my initFields_SelectedRTSLayersPlayerGameInputProcessor
        my jset selectedRTSLayersPlayerGameInput $selectedRTSLayersPlayerGameInput
    }
}

namespace eval ::SelectedRTSLayersPlayerGameInputProcessor {
}


