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

if {[info object isa class ::CapitalEventListenerInterface]} {
    oo::define ::CapitalEventListenerInterface superclass ::JObject
} else {
oo::class create ::CapitalEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::CapitalEventListenerInterface {
    method initDefaults_CapitalEventListenerInterface {} {
    }
    method initFields_CapitalEventListenerInterface {} {
        return
    }
    

    method onCapitalChangeEvent {event} {
        ::error [jexception AbstractMethodError onCapitalChangeEvent]
    }
}
jregisterclass {org.allbinary.game.layer.capital.event.CapitalEventListenerInterface} ::CapitalEventListenerInterface {::EventListenerInterface}

namespace eval ::CapitalEventListenerInterface {
}


