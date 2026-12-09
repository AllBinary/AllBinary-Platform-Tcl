# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::CapitalEventHandler]} {
    oo::define ::CapitalEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::CapitalEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::CapitalEventHandler {
    method initDefaults_CapitalEventHandler {} {
    }
    method initFields_CapitalEventHandler {} {
        return
    }
    
    constructor {} {
        my initDefaults_CapitalEventHandler
        next
        my initFields_CapitalEventHandler
    }
    

    method process {eventObject eventListenerInterface} {
        set capitalEventListenerInterface $eventListenerInterface
        $capitalEventListenerInterface onCapitalChangeEvent $eventObject
    }
}
jregisterclass {org.allbinary.game.layer.capital.event.CapitalEventHandler} ::CapitalEventHandler

namespace eval ::CapitalEventHandler {
}


