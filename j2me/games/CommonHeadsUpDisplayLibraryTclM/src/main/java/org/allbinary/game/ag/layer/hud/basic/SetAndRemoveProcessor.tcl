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
# package org.allbinary.game.ag.layer.hud.basic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor}

if {[info object isa class ::SetAndRemoveProcessor]} {
    oo::define ::SetAndRemoveProcessor superclass ::Processor
} else {
oo::class create ::SetAndRemoveProcessor {
    superclass ::Processor
}
}

oo::define ::SetAndRemoveProcessor {
    method initDefaults_SetAndRemoveProcessor {} {
        my jset updateMeasurementProcessor {}
    }
    method initFields_SetAndRemoveProcessor {} {
        
        return
    }
    
    constructor {updateMeasurementProcessor} {
        my initDefaults_SetAndRemoveProcessor
        next
        my initFields_SetAndRemoveProcessor
        my jset updateMeasurementProcessor $updateMeasurementProcessor
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [my jget updateMeasurementProcessor] setAndRemoveProcess
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor} ::SetAndRemoveProcessor

namespace eval ::SetAndRemoveProcessor {
}


