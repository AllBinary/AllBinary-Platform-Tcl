#
# AllBinary Open License Version 1
# Copyright (c) 2026 AllBinary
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

if {[info object isa class ::InitGameProcessor]} {
    oo::define ::InitGameProcessor superclass ::Processor
} else {
oo::class create ::InitGameProcessor {
    superclass ::Processor
}
}

oo::define ::InitGameProcessor {
    method initDefaults_InitGameProcessor {} {
        my jset gameCanvas {}
    }
    method initFields_InitGameProcessor {} {
        
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_InitGameProcessor
        next
        my initFields_InitGameProcessor
        my jset gameCanvas $gameCanvas
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        if {[[::ProgressCanvasFactory::getInstance] isInGame]} {
            [my jget gameCanvas] setProcessGameProcessorInit
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.InitGameProcessor} ::InitGameProcessor

namespace eval ::InitGameProcessor {
}


