# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::GeographicMapEventHandler]} {
    oo::define ::GeographicMapEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::GeographicMapEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::GeographicMapEventHandler {
    method initDefaults_GeographicMapEventHandler {} {
        my variable list
        set list {}
    }
    method initFields_GeographicMapEventHandler {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_GeographicMapEventHandler
        next
        my initFields_GeographicMapEventHandler
    }
    

    method addListener {gameLayer} {
        my variable list
        if {[expr {![$list contains $gameLayer]}]} {
            $list add $gameLayer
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
    
    method fireEvent {args} {
        if {[llength $args] == 0} {
        my variable list
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            try {
                set gameLayer [$list get $index]
                $gameLayer move
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapEventHandler} ::GeographicMapEventHandler

namespace eval ::GeographicMapEventHandler {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GeographicMapEventHandler new]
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
        return [::GeographicMapEventHandler::staticGet_instance]
    }
}


