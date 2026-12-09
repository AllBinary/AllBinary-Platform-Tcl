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
# package org.allbinary.game.rts.technology.event

if {[info object isa class ::TechEventListenerInterface]} {
    oo::define ::TechEventListenerInterface superclass ::JObject
} else {
oo::class create ::TechEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::TechEventListenerInterface {
    method initDefaults_TechEventListenerInterface {} {
    }
    method initFields_TechEventListenerInterface {} {
        return
    }
    

    method onTechEvent {event} {
        ::error [jexception AbstractMethodError onTechEvent]
    }
}
jregisterclass {org.allbinary.game.rts.technology.event.TechEventListenerInterface} ::TechEventListenerInterface {::EventListenerInterface}

namespace eval ::TechEventListenerInterface {
}


