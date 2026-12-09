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
# package org.allbinary.game.midlet
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::DemoGameMidletEvent]} {
    oo::define ::DemoGameMidletEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::DemoGameMidletEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::DemoGameMidletEvent {
    method initDefaults_DemoGameMidletEvent {} {
        my jset demoGameMidletState {}
    }
    method initFields_DemoGameMidletEvent {} {
        
        return
    }
    
    constructor {anyType demoGameMidletState} {
        my initDefaults_DemoGameMidletEvent
        next $anyType
        my initFields_DemoGameMidletEvent
        my jset demoGameMidletState $demoGameMidletState
    }
    

    method init {anyType} {
        my setSource $anyType
    }
    

    method setDemoGameMidletState {demoGameMidletState} {
        my jset demoGameMidletState $demoGameMidletState
    }
    

    method getDemoGameMidletState {} {
        return [my jget demoGameMidletState]
    }
}
jregisterclass {org.allbinary.game.midlet.DemoGameMidletEvent} ::DemoGameMidletEvent

namespace eval ::DemoGameMidletEvent {
}


