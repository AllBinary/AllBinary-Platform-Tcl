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
# package org.allbinary.media.graphics.geography.map.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::GeographicMapCellPositionEventHandler]} {
    oo::define ::GeographicMapCellPositionEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::GeographicMapCellPositionEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::GeographicMapCellPositionEventHandler {
    method initDefaults_GeographicMapCellPositionEventHandler {} {
        my variable list
        set list {}
    }
    method initFields_GeographicMapCellPositionEventHandler {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_GeographicMapCellPositionEventHandler
        next
        my initFields_GeographicMapCellPositionEventHandler
    }
    

    method addListener {miniMapLayer} {
        my variable list
        if {[expr {![$list contains $miniMapLayer]}]} {
            $list add $miniMapLayer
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
                set miniMapLayer [$list get $index]
                $miniMapLayer onGeographicMapCellPositionEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        my [jsupermethod [self class] fireEvent] $eventObject
    }
    

    method fireRemoveEvent {eventObject} {
        set list [my jget eventListenerInterfaceList]
        for {set index [[my jget list] size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            try {
                set miniMapLayer [[my jget list] get $index]
                $miniMapLayer onRemoveGeographicMapCellPositionEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        set eventListenerInterface {}
        set geographicMapCellPositionEventListenerInterface {}
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            try {
                set eventListenerInterface [$list get $index]
                set geographicMapCellPositionEventListenerInterface $eventListenerInterface
                $geographicMapCellPositionEventListenerInterface onRemoveGeographicMapCellPositionEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
    }
    

    method process {eventObject eventListenerInterface} {
        set geographicMapCellPositionEventListenerInterface $eventListenerInterface
        $geographicMapCellPositionEventListenerInterface onGeographicMapCellPositionEvent $eventObject
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler} ::GeographicMapCellPositionEventHandler

namespace eval ::GeographicMapCellPositionEventHandler {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GeographicMapCellPositionEventHandler new]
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
        return [::GeographicMapCellPositionEventHandler::staticGet_instance]
    }
}


