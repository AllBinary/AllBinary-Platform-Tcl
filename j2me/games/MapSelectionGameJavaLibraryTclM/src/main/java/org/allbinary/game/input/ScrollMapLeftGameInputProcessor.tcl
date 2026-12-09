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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ScrollMapGameInputProcessor}

if {[info object isa class ::ScrollMapLeftGameInputProcessor]} {
    oo::define ::ScrollMapLeftGameInputProcessor superclass ::ScrollMapGameInputProcessor
} else {
oo::class create ::ScrollMapLeftGameInputProcessor {
    superclass ::ScrollMapGameInputProcessor
}
}

oo::define ::ScrollMapLeftGameInputProcessor {
    method initDefaults_ScrollMapLeftGameInputProcessor {} {
    }
    method initFields_ScrollMapLeftGameInputProcessor {} {
        return
    }
    
    constructor {scrollMapPlayerGameInput} {
        my initDefaults_ScrollMapLeftGameInputProcessor
        next $scrollMapPlayerGameInput
        my initFields_ScrollMapLeftGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget scrollMapPlayerGameInput] left
    }
}
jregisterclass {org.allbinary.game.input.ScrollMapLeftGameInputProcessor} ::ScrollMapLeftGameInputProcessor

namespace eval ::ScrollMapLeftGameInputProcessor {
}


