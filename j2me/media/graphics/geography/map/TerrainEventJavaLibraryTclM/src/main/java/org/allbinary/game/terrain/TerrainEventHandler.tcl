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
# package org.allbinary.game.terrain
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::TerrainEventHandler]} {
    oo::define ::TerrainEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::TerrainEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::TerrainEventHandler {
    method initDefaults_TerrainEventHandler {} {
        my variable list
        set list {}
    }
    method initFields_TerrainEventHandler {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    
    constructor {} {
        my initDefaults_TerrainEventHandler
        next
        my initFields_TerrainEventHandler
    }
    

    method addListener {terrainEventListener} {
        my variable list
        if {[expr {![$list contains $terrainEventListener]}]} {
            $list add $terrainEventListener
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
                set terrainEventListener [$list get $index]
                $terrainEventListener onTerrainEvent $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        my [jsupermethod [self class] fireEvent] $eventObject
    }
    

    method process {eventObject eventListenerInterface} {
        set terrainEventListenerInterface $eventListenerInterface
        $terrainEventListenerInterface onTerrainEvent $eventObject
    }
}
jregisterclass {org.allbinary.game.terrain.TerrainEventHandler} ::TerrainEventHandler

namespace eval ::TerrainEventHandler {
    variable hashtableValue {}
    variable hashtableSet 0
    proc staticGet_hashtable {} {
        variable hashtableValue
        variable hashtableSet
        if {!$hashtableSet} {
            set hashtableSet 1
            set hashtableValue [[::StdUtil::getInstance] jget NULL_TABLE]
        }
        return $hashtableValue
    }
    proc staticSet_hashtable {value} {
        variable hashtableValue
        variable hashtableSet
        set hashtableSet 1
        set hashtableValue $value
    }
    proc init {} {
        ::TerrainEventHandler::staticSet_hashtable [[::StdUtil::getInstance] createHashtable]
    }
    proc getInstance {anyType} {
        set eventHandlerCanBeNull [[::TerrainEventHandler::staticGet_hashtable] get $anyType]
        if {[expr {$eventHandlerCanBeNull eq {}}]} {
            set eventHandlerCanBeNull [::TerrainEventHandler new]
            [::TerrainEventHandler::staticGet_hashtable] put $anyType $eventHandlerCanBeNull
        }
        return $eventHandlerCanBeNull
    }
}


