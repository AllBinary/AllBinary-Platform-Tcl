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

if {[info object isa class ::DemoGameMidletStateFactory]} {
    oo::define ::DemoGameMidletStateFactory superclass ::JObject
} else {
oo::class create ::DemoGameMidletStateFactory {
    superclass ::JObject
}
}

oo::define ::DemoGameMidletStateFactory {
    method initDefaults_DemoGameMidletStateFactory {} {
        my variable NONE START_DEMO START_GAME START_INPUT_MAPPING
        set NONE {}
        set START_DEMO {}
        set START_GAME {}
        set START_INPUT_MAPPING {}
    }
    method initFields_DemoGameMidletStateFactory {} {
        my jset NONE [::DemoGameMidletState new]
        my jset START_DEMO [::DemoGameMidletState new]
        my jset START_GAME [::DemoGameMidletState new]
        my jset START_INPUT_MAPPING [::DemoGameMidletState new]
        return
    }
    
    constructor {} {
        my initDefaults_DemoGameMidletStateFactory
        next
        my initFields_DemoGameMidletStateFactory
    }
    
}
jregisterclass {org.allbinary.game.midlet.DemoGameMidletStateFactory} ::DemoGameMidletStateFactory

namespace eval ::DemoGameMidletStateFactory {
    variable STATEValue {}
    variable STATESet 0
    proc staticGet_STATE {} {
        variable STATEValue
        variable STATESet
        if {!$STATESet} {
            set STATESet 1
            set STATEValue [::DemoGameMidletStateFactory new]
        }
        return $STATEValue
    }
    proc staticSet_STATE {value} {
        variable STATEValue
        variable STATESet
        set STATESet 1
        set STATEValue $value
    }
    proc getInstance {} {
        return [::DemoGameMidletStateFactory::staticGet_STATE]
    }
}


