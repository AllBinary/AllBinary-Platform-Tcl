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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor}

if {[info object isa class ::GameProcessor]} {
    oo::define ::GameProcessor superclass ::Processor
} else {
oo::class create ::GameProcessor {
    superclass ::Processor
}
}

oo::define ::GameProcessor {
    method initDefaults_GameProcessor {} {
        my jset gameCanvas {}
    }
    method initFields_GameProcessor {} {
        
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_GameProcessor
        next
        my initFields_GameProcessor
        my jset gameCanvas $gameCanvas
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [my jget gameCanvas] processPlayingGame
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameProcessor} ::GameProcessor

namespace eval ::GameProcessor {
}


