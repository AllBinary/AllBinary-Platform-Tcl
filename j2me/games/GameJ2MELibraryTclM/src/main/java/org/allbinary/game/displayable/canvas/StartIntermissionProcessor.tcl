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

if {[info object isa class ::StartIntermissionProcessor]} {
    oo::define ::StartIntermissionProcessor superclass ::Processor
} else {
oo::class create ::StartIntermissionProcessor {
    superclass ::Processor
}
}

oo::define ::StartIntermissionProcessor {
    method initDefaults_StartIntermissionProcessor {} {
        my variable logUtil commonStrings gameCanvas WAIT
        set logUtil {}
        set commonStrings {}
        set gameCanvas {}
        set WAIT 0
    }
    method initFields_StartIntermissionProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset WAIT 5000
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_StartIntermissionProcessor
        next
        my initFields_StartIntermissionProcessor
        my jset gameCanvas $gameCanvas
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable gameCanvas
        if {[[[$gameCanvas getStartIntermissionInterface] getTimeDelayHelper] isElapsedTNT [my jget WAIT]]} {
            [my jget logUtil] putF "Intermission End" [self] [[my jget commonStrings] jget PROCESS]
            [$gameCanvas getStartIntermissionInterface] setEnabled false
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.StartIntermissionProcessor} ::StartIntermissionProcessor

namespace eval ::StartIntermissionProcessor {
}


