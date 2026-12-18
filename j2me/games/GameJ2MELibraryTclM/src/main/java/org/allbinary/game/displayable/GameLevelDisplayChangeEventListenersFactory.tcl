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
# package org.allbinary.game.displayable

if {[info object isa class ::GameLevelDisplayChangeEventListenersFactory]} {
    oo::define ::GameLevelDisplayChangeEventListenersFactory superclass ::JObject
} else {
oo::class create ::GameLevelDisplayChangeEventListenersFactory {
    superclass ::JObject
}
}

oo::define ::GameLevelDisplayChangeEventListenersFactory {
    method initDefaults_GameLevelDisplayChangeEventListenersFactory {} {
        my variable list
        set list {}
    }
    method initFields_GameLevelDisplayChangeEventListenersFactory {} {
        my jset list [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_GameLevelDisplayChangeEventListenersFactory
        next
        my initFields_GameLevelDisplayChangeEventListenersFactory
    }
    
    

    method add {displayChangeEventListener} {
        [my jget list] add $displayChangeEventListener
        [::DisplayChangeEventHandler::getInstance] addListenerInterface $displayChangeEventListener
    }
    

    method clear {} {
        my variable list
        set displayChangeEventHandler [::DisplayChangeEventHandler::getInstance]
        set displayChangeEventListener {}
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set displayChangeEventListener [[$list jget objectArray] get $index]
            $displayChangeEventHandler removeListener $displayChangeEventListener
        }
        $list clear
    }
}
jregisterclass {org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory} ::GameLevelDisplayChangeEventListenersFactory

namespace eval ::GameLevelDisplayChangeEventListenersFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameLevelDisplayChangeEventListenersFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::GameLevelDisplayChangeEventListenersFactory::staticGet_instance]
    }
}


