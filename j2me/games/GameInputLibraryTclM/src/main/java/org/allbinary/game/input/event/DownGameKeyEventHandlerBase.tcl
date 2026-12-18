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

if {[info object isa class ::DownGameKeyEventHandlerBase]} {
    oo::define ::DownGameKeyEventHandlerBase superclass ::BasicEventHandler
} else {
oo::class create ::DownGameKeyEventHandlerBase {
    superclass ::BasicEventHandler
}
}

oo::define ::DownGameKeyEventHandlerBase {
    method initDefaults_DownGameKeyEventHandlerBase {} {
        my variable list
        set list {}
    }
    method initFields_DownGameKeyEventHandlerBase {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_DownGameKeyEventHandlerBase
        next
        my initFields_DownGameKeyEventHandlerBase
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
    

    method removeListenerSingleThreaded {eventListenerInterface} {
        [my jget list] remove $eventListenerInterface
        my [jsupermethod [self class] removeListenerSingleThreaded] $eventListenerInterface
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
                $playerGameInput onDownGameKeyEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        my [jsupermethod [self class] fireEvent] $eventObject
    }
    

    method process {eventObject eventListenerInterface} {
        set downGameKeyEventListenerInterface $eventListenerInterface
        $downGameKeyEventListenerInterface onDownGameKeyEvent $eventObject
    }
    

    method toString {} {
        my variable list
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        $stringBuffer append [::DownGameKeyEventHandlerBase::staticGet_TOTAL_LISTENERS]
        $stringBuffer appendint [$list size]
        set eventListenerInterface {}
        set size [$list size]
        set index 0
        while {[expr {$index < $size}]} {
            try {
                set eventListenerInterface [$list get $index]
                $stringBuffer append [::DownGameKeyEventHandlerBase::staticGet_LISTENER_LABEL]
                $stringBuffer append [jstr $eventListenerInterface]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget TOSTRING] $e
            }
            jpostincr index 1
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.input.event.DownGameKeyEventHandlerBase} ::DownGameKeyEventHandlerBase

namespace eval ::DownGameKeyEventHandlerBase {
    variable TOTAL_LISTENERSValue {}
    variable TOTAL_LISTENERSSet 0
    proc staticGet_TOTAL_LISTENERS {} {
        variable TOTAL_LISTENERSValue
        variable TOTAL_LISTENERSSet
        if {!$TOTAL_LISTENERSSet} {
            set TOTAL_LISTENERSSet 1
            set TOTAL_LISTENERSValue " Total PlayerGameInput Listeners: "
        }
        return $TOTAL_LISTENERSValue
    }
    proc staticSet_TOTAL_LISTENERS {value} {
        variable TOTAL_LISTENERSValue
        variable TOTAL_LISTENERSSet
        set TOTAL_LISTENERSSet 1
        set TOTAL_LISTENERSValue $value
    }
    variable LISTENER_LABELValue {}
    variable LISTENER_LABELSet 0
    proc staticGet_LISTENER_LABEL {} {
        variable LISTENER_LABELValue
        variable LISTENER_LABELSet
        if {!$LISTENER_LABELSet} {
            set LISTENER_LABELSet 1
            set LISTENER_LABELValue " PlayerGameInput Listener: "
        }
        return $LISTENER_LABELValue
    }
    proc staticSet_LISTENER_LABEL {value} {
        variable LISTENER_LABELValue
        variable LISTENER_LABELSet
        set LISTENER_LABELSet 1
        set LISTENER_LABELValue $value
    }
}


