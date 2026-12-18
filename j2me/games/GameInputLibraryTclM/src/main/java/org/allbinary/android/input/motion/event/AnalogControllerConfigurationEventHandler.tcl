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
# package org.allbinary.android.input.motion.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::AnalogControllerConfigurationEventHandler]} {
    oo::define ::AnalogControllerConfigurationEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::AnalogControllerConfigurationEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::AnalogControllerConfigurationEventHandler {
    method initDefaults_AnalogControllerConfigurationEventHandler {} {
        my variable list
        set list {}
    }
    method initFields_AnalogControllerConfigurationEventHandler {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_AnalogControllerConfigurationEventHandler
        next
        my initFields_AnalogControllerConfigurationEventHandler
    }
    

    method addListener {analogControllerConfigurationEventListenerInterface} {
        my variable list
        if {[expr {![$list contains $analogControllerConfigurationEventListenerInterface]}]} {
            $list add $analogControllerConfigurationEventListenerInterface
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
                $playerGameInput onAnalogControllerConfigurationEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        my [jsupermethod [self class] fireEvent] $eventObject
    }
    

    method process {eventObject eventListenerInterface} {
        set analogControllerConfigurationEventListenerInterface $eventListenerInterface
        $analogControllerConfigurationEventListenerInterface onAnalogControllerConfigurationEvent $eventObject
    }
}
jregisterclass {org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler} ::AnalogControllerConfigurationEventHandler

namespace eval ::AnalogControllerConfigurationEventHandler {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AnalogControllerConfigurationEventHandler new]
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
        return [::AnalogControllerConfigurationEventHandler::staticGet_instance]
    }
}


