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
# package org.allbinary.game.configuration
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Gauge}

if {[info object isa class ::GameConfigurationGauge]} {
    oo::define ::GameConfigurationGauge superclass ::Gauge
} else {
oo::class create ::GameConfigurationGauge {
    superclass ::Gauge
}
}

oo::define ::GameConfigurationGauge {
    method initDefaults_GameConfigurationGauge {} {
    }
    method initFields_GameConfigurationGauge {} {
        return
    }
    
    constructor {gameConfiguration} {
        my initDefaults_GameConfigurationGauge
        next [$gameConfiguration getName] [junbox [$gameConfiguration isModifiable] booleanValue] [jint [expr {[junbox [$gameConfiguration getMaxValue] intValue] - [junbox [$gameConfiguration getMinValue] intValue]}]] [jint [expr {[junbox [$gameConfiguration getValue] intValue] - [junbox [$gameConfiguration getMinValue] intValue]}]]
        my initFields_GameConfigurationGauge
    }
}
jregisterclass {org.allbinary.game.configuration.GameConfigurationGauge} ::GameConfigurationGauge

namespace eval ::GameConfigurationGauge {
}


