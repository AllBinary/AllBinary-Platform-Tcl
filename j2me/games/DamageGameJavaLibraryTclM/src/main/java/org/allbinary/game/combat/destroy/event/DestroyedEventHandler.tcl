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
# package org.allbinary.game.combat.destroy.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::DestroyedEventHandler]} {
    oo::define ::DestroyedEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::DestroyedEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::DestroyedEventHandler {
    method initDefaults_DestroyedEventHandler {} {
        my jset list {}
    }
    method initFields_DestroyedEventHandler {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_DestroyedEventHandler
        next
        my initFields_DestroyedEventHandler
    }
    
    method addListener {args} {
        if {[llength $args] == 1} {
            lassign $args collidableDestroyableDamageableLayer
        if {[expr {![[my jget list] contains $collidableDestroyableDamageableLayer]}]} {
            [my jget list] add $collidableDestroyableDamageableLayer
        }
            return
        }
        return [next {*}$args]
    }
    

    method removeAllListeners {} {
        [my jget list] clear
        next
    }
    
    method removeListener {args} {
        if {[llength $args] == 1} {
            lassign $args eventListenerInterface
        [my jget list] remove $eventListenerInterface
        next $eventListenerInterface
            return
        }
        return [next {*}$args]
    }
    

    method fireEvent {eventObject} {
        for {set index [[my jget list] size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            try {
                set collidableDestroyableDamageableLayer [[[my jget list] jget objectArray] get $index]
                $collidableDestroyableDamageableLayer onDestroyed $eventObject
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
        next $eventObject
    }
    
    method process {args} {
        if {[llength $args] == 2} {
            lassign $args eventObject eventListenerInterface
        set destroyedEventListenerInterface $eventListenerInterface
        $destroyedEventListenerInterface onDestroyed $eventObject
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.combat.destroy.event.DestroyedEventHandler} ::DestroyedEventHandler

namespace eval ::DestroyedEventHandler {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DestroyedEventHandler new]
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
        return [::DestroyedEventHandler::staticGet_instance]
    }
}


