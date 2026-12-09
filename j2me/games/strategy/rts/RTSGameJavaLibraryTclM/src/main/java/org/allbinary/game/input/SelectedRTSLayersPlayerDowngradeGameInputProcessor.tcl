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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SelectedRTSLayersPlayerGameInputProcessor}

if {[info object isa class ::SelectedRTSLayersPlayerDowngradeGameInputProcessor]} {
    oo::define ::SelectedRTSLayersPlayerDowngradeGameInputProcessor superclass ::SelectedRTSLayersPlayerGameInputProcessor
} else {
oo::class create ::SelectedRTSLayersPlayerDowngradeGameInputProcessor {
    superclass ::SelectedRTSLayersPlayerGameInputProcessor
}
}

oo::define ::SelectedRTSLayersPlayerDowngradeGameInputProcessor {
    method initDefaults_SelectedRTSLayersPlayerDowngradeGameInputProcessor {} {
    }
    method initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor {} {
        return
    }
    
    constructor {selectedRTSLayersPlayerGameInput} {
        my initDefaults_SelectedRTSLayersPlayerDowngradeGameInputProcessor
        next $selectedRTSLayersPlayerGameInput
        my initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget selectedRTSLayersPlayerGameInput] downgrade
    }
}
jregisterclass {org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor} ::SelectedRTSLayersPlayerDowngradeGameInputProcessor

namespace eval ::SelectedRTSLayersPlayerDowngradeGameInputProcessor {
}


