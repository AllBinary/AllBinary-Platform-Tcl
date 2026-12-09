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
# package org.allbinary.game.configuration.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::GameFeatureEvent]} {
    oo::define ::GameFeatureEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::GameFeatureEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::GameFeatureEvent {
    method initDefaults_GameFeatureEvent {} {
        my jset whatChanged {}
    }
    method initFields_GameFeatureEvent {} {
        
        return
    }
    
    constructor {anyType whatChanged} {
        my initDefaults_GameFeatureEvent
        next $anyType
        my initFields_GameFeatureEvent
        my jset whatChanged $whatChanged
    }
    

    method getWhatChanged {} {
        return [my jget whatChanged]
    }
    

    method getGameOption {} {
        return [my getSource]
    }
}
jregisterclass {org.allbinary.game.configuration.event.GameFeatureEvent} ::GameFeatureEvent

namespace eval ::GameFeatureEvent {
}


