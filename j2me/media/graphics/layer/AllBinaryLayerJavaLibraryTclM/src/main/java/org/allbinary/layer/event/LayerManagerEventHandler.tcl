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
# package org.allbinary.layer.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::LayerManagerEventHandler]} {
    oo::define ::LayerManagerEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::LayerManagerEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::LayerManagerEventHandler {
    method initDefaults_LayerManagerEventHandler {} {
        my variable list CREATE DELETE
        set list {}
        set CREATE {}
        set DELETE {}
    }
    method initFields_LayerManagerEventHandler {} {
        my jset list [::BasicArrayListD new]
        my jset CREATE "Create"
        my jset DELETE "Delete"
        return
    }
    
    
    constructor {} {
        my initDefaults_LayerManagerEventHandler
        next
        my initFields_LayerManagerEventHandler
    }
    

    method addListener {layerManagerEventListener} {
        my variable list
        if {[expr {![$list contains $layerManagerEventListener]}]} {
            $list add $layerManagerEventListener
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
                set layerManagerEventListener [[$list jget objectArray] get $index]
                $layerManagerEventListener onCreateLayerManagerEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        my [jsupermethod [self class] fireEvent] $eventObject
    }
    

    method fireDeleteEvent {eventObject} {
        my variable list
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            try {
                set layerManagerEventListener [[$list jget objectArray] get $index]
                $layerManagerEventListener onDeleteLayerManagerEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        set eventListenerInterfaceList [my jget eventListenerInterfaceList]
        set eventListenerInterface {}
        set layerManagerEventListenerInterface {}
        set listenerIndex 0
        while {[expr {$listenerIndex < [$eventListenerInterfaceList size]}]} {
            try {
                set eventListenerInterface [[$eventListenerInterfaceList jget objectArray] get $listenerIndex]
                set layerManagerEventListenerInterface $eventListenerInterface
                $layerManagerEventListenerInterface onDeleteLayerManagerEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
            jpostincr listenerIndex 1
        }
    }
    

    method process {eventObject eventListenerInterface} {
        set layerManagerEventListenerInterface $eventListenerInterface
        $layerManagerEventListenerInterface onCreateLayerManagerEvent $eventObject
    }
}
jregisterclass {org.allbinary.layer.event.LayerManagerEventHandler} ::LayerManagerEventHandler

namespace eval ::LayerManagerEventHandler {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LayerManagerEventHandler new]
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
        return [::LayerManagerEventHandler::staticGet_instance]
    }
}


