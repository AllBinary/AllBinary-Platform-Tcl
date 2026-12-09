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

if {[info object isa class ::ScrollMapDownGameInputProcessor]} {
    oo::define ::ScrollMapDownGameInputProcessor superclass ::ScrollMapGameInputProcessor
} else {
oo::class create ::ScrollMapDownGameInputProcessor {
    superclass ::ScrollMapGameInputProcessor
}
}

oo::define ::ScrollMapDownGameInputProcessor {
    method initDefaults_ScrollMapDownGameInputProcessor {} {
    }
    method initFields_ScrollMapDownGameInputProcessor {} {
        return
    }
    
    constructor {scrollMapPlayerGameInput} {
        my initDefaults_ScrollMapDownGameInputProcessor
        next $scrollMapPlayerGameInput
        my initFields_ScrollMapDownGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget scrollMapPlayerGameInput] down
    }
}
jregisterclass {org.allbinary.game.input.ScrollMapDownGameInputProcessor} ::ScrollMapDownGameInputProcessor

namespace eval ::ScrollMapDownGameInputProcessor {
}


