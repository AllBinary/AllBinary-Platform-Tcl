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

if {[info object isa class ::NextUnremoveableProcessor]} {
    oo::define ::NextUnremoveableProcessor superclass ::Processor
} else {
oo::class create ::NextUnremoveableProcessor {
    superclass ::Processor
}
}

oo::define ::NextUnremoveableProcessor {
    method initDefaults_NextUnremoveableProcessor {} {
        my jset updateMeasurementProcessor {}
    }
    method initFields_NextUnremoveableProcessor {} {
        
        return
    }
    
    constructor {updateMeasurementProcessor} {
        my initDefaults_NextUnremoveableProcessor
        next
        my initFields_NextUnremoveableProcessor
        my jset updateMeasurementProcessor $updateMeasurementProcessor
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [my jget updateMeasurementProcessor] setNextUnremoveableProcess
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor} ::NextUnremoveableProcessor

namespace eval ::NextUnremoveableProcessor {
}


