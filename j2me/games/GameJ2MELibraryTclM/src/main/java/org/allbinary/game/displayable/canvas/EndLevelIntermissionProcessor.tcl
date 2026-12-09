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

if {[info object isa class ::EndLevelIntermissionProcessor]} {
    oo::define ::EndLevelIntermissionProcessor superclass ::Processor
} else {
oo::class create ::EndLevelIntermissionProcessor {
    superclass ::Processor
}
}

oo::define ::EndLevelIntermissionProcessor {
    method initDefaults_EndLevelIntermissionProcessor {} {
        my jset gameCanvas {}
    }
    method initFields_EndLevelIntermissionProcessor {} {
        
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_EndLevelIntermissionProcessor
        next
        my initFields_EndLevelIntermissionProcessor
        my jset gameCanvas $gameCanvas
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [my jget gameCanvas] processEndLevelIntermissionGameState
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.EndLevelIntermissionProcessor} ::EndLevelIntermissionProcessor

namespace eval ::EndLevelIntermissionProcessor {
}


