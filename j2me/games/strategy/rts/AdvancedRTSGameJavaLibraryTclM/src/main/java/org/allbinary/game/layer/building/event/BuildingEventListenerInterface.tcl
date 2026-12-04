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
# package org.allbinary.game.layer.building.event

if {[info object isa class ::BuildingEventListenerInterface]} {
    oo::define ::BuildingEventListenerInterface superclass ::JObject
} else {
oo::class create ::BuildingEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::BuildingEventListenerInterface {
    method initFields_BuildingEventListenerInterface {} {
        return
    }
    

    method onBuildingEvent {event} {
        error [jexception AbstractMethodError onBuildingEvent]
    }
}

namespace eval ::BuildingEventListenerInterface {
}


