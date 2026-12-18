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
# package org.allbinary.game.input.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::PressGameKeyEventHandler]} {
    oo::define ::PressGameKeyEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::PressGameKeyEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::PressGameKeyEventHandler {
    method initDefaults_PressGameKeyEventHandler {} {
        my variable list
        set list {}
    }
    method initFields_PressGameKeyEventHandler {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_PressGameKeyEventHandler
        next
        my initFields_PressGameKeyEventHandler
    }
    

    method addListener {playerGameInput} {
        my variable list
        if {[expr {![$list contains $playerGameInput]}]} {
            $list add $playerGameInput
        }
    }
    

    method removeAllListeners {} {
        [my jget list] clear
        my [jsupermethod [self class] removeAllListeners]
    }
    

    method removeListener {eventListenerInterface} {
        [my jget list] remove $eventListenerInterface
        my [jsupermethod [self class] removeListener] $eventListenerInterface
    }
    

    method fireEvent {eventObject} {
        my variable list
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            try {
                set playerGameInput [[$list jget objectArray] get $index]
                $playerGameInput onPressGameKeyEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        my [jsupermethod [self class] fireEvent] $eventObject
    }
    

    method process {eventObject eventListenerInterface} {
        set pressGameKeyEventListenerInterface $eventListenerInterface
        $pressGameKeyEventListenerInterface onPressGameKeyEvent $eventObject
    }
}
jregisterclass {org.allbinary.game.input.event.PressGameKeyEventHandler} ::PressGameKeyEventHandler

namespace eval ::PressGameKeyEventHandler {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PressGameKeyEventHandler new]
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
        return [::PressGameKeyEventHandler::staticGet_instance]
    }
}


