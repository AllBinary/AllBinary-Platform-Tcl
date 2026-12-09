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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameInputProcessor}

if {[info object isa class ::ScrollMapGameInputProcessor]} {
    oo::define ::ScrollMapGameInputProcessor superclass ::GameInputProcessor
} else {
oo::class create ::ScrollMapGameInputProcessor {
    superclass ::GameInputProcessor
}
}

oo::define ::ScrollMapGameInputProcessor {
    method initDefaults_ScrollMapGameInputProcessor {} {
        my jset scrollMapPlayerGameInput {}
    }
    method initFields_ScrollMapGameInputProcessor {} {
        
        return
    }
    
    constructor {scrollMapPlayerGameInput} {
        my initDefaults_ScrollMapGameInputProcessor
        next
        my initFields_ScrollMapGameInputProcessor
        my jset scrollMapPlayerGameInput $scrollMapPlayerGameInput
    }
}
jregisterclass {org.allbinary.game.input.ScrollMapGameInputProcessor} ::ScrollMapGameInputProcessor

namespace eval ::ScrollMapGameInputProcessor {
}


