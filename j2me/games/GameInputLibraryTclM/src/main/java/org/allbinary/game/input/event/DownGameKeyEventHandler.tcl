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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DownGameKeyEventHandlerBase}

if {[info object isa class ::DownGameKeyEventHandler]} {
    oo::define ::DownGameKeyEventHandler superclass ::DownGameKeyEventHandlerBase
} else {
oo::class create ::DownGameKeyEventHandler {
    superclass ::DownGameKeyEventHandlerBase
}
}

oo::define ::DownGameKeyEventHandler {
    method initDefaults_DownGameKeyEventHandler {} {
        my variable playerInputIdFactory
        set playerInputIdFactory {}
    }
    method initFields_DownGameKeyEventHandler {} {
        my jset playerInputIdFactory [::LocalPlayerInputIdFactory::getInstance]
        return
    }
    
    

    method getInstanceForDevice {deviceId} {
        set playerInputId [[my jget playerInputIdFactory] getPlayerForDevice $deviceId]
        return [[::DownGameKeyEventHandler::staticGet_instanceArray] get $playerInputId]
    }
    

    method getInstanceForPlayer {playerInputId} {
        return [[::DownGameKeyEventHandler::staticGet_instanceArray] get $playerInputId]
    }
    
    constructor {} {
        my initDefaults_DownGameKeyEventHandler
        next
        my initFields_DownGameKeyEventHandler
    }
    

    method removeAllListeners {} {
        my [jsupermethod [self class] removeAllListeners]
        for {set index [jint [expr {[[::DownGameKeyEventHandler::staticGet_instanceArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [[::DownGameKeyEventHandler::staticGet_instanceArray] get $index] removeAllListeners
        }
    }
    

    method removeListenerSingleThreaded {eventListenerInterface} {
        my [jsupermethod [self class] removeListenerSingleThreaded] $eventListenerInterface
        for {set index [jint [expr {[[::DownGameKeyEventHandler::staticGet_instanceArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [[::DownGameKeyEventHandler::staticGet_instanceArray] get $index] removeListenerSingleThreaded $eventListenerInterface
        }
    }
    

    method removeListener {eventListenerInterface} {
        my [jsupermethod [self class] removeListener] $eventListenerInterface
        for {set index [jint [expr {[[::DownGameKeyEventHandler::staticGet_instanceArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [[::DownGameKeyEventHandler::staticGet_instanceArray] get $index] removeListener $eventListenerInterface
        }
    }
}
jregisterclass {org.allbinary.game.input.event.DownGameKeyEventHandler} ::DownGameKeyEventHandler

namespace eval ::DownGameKeyEventHandler {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DownGameKeyEventHandler new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable instanceArrayValue {}
    variable instanceArraySet 0
    proc staticGet_instanceArray {} {
        variable instanceArrayValue
        variable instanceArraySet
        if {!$instanceArraySet} {
            set instanceArraySet 1
            set instanceArrayValue [jarrayfrom [list [::DownGameKeyEventHandlerBase new] [::DownGameKeyEventHandlerBase new] [::DownGameKeyEventHandlerBase new] [::DownGameKeyEventHandlerBase new] [::DownGameKeyEventHandlerBase new] [::DownGameKeyEventHandlerBase new]] {ClassOrInterfaceType}]
        }
        return $instanceArrayValue
    }
    proc staticSet_instanceArray {value} {
        variable instanceArrayValue
        variable instanceArraySet
        set instanceArraySet 1
        set instanceArrayValue $value
    }
    proc getInstance {} {
        return [::DownGameKeyEventHandler::staticGet_instance]
    }
}


