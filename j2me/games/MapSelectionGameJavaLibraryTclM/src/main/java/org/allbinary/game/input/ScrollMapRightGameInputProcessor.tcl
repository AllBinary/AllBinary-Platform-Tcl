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

if {[info object isa class ::ScrollMapRightGameInputProcessor]} {
    oo::define ::ScrollMapRightGameInputProcessor superclass ::ScrollMapGameInputProcessor
} else {
oo::class create ::ScrollMapRightGameInputProcessor {
    superclass ::ScrollMapGameInputProcessor
}
}

oo::define ::ScrollMapRightGameInputProcessor {
    method initDefaults_ScrollMapRightGameInputProcessor {} {
    }
    method initFields_ScrollMapRightGameInputProcessor {} {
        return
    }
    
    constructor {scrollMapPlayerGameInput} {
        my initDefaults_ScrollMapRightGameInputProcessor
        next $scrollMapPlayerGameInput
        my initFields_ScrollMapRightGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget scrollMapPlayerGameInput] right
    }
}
jregisterclass {org.allbinary.game.input.ScrollMapRightGameInputProcessor} ::ScrollMapRightGameInputProcessor

namespace eval ::ScrollMapRightGameInputProcessor {
}


