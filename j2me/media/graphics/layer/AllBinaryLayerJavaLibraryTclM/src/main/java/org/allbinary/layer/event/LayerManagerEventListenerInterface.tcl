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

if {[info object isa class ::LayerManagerEventListenerInterface]} {
    oo::define ::LayerManagerEventListenerInterface superclass ::JObject
} else {
oo::class create ::LayerManagerEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::LayerManagerEventListenerInterface {
    method initDefaults_LayerManagerEventListenerInterface {} {
    }
    method initFields_LayerManagerEventListenerInterface {} {
        return
    }
    

    method onCreateLayerManagerEvent {layerManagerEvent} {
        ::error [jexception AbstractMethodError onCreateLayerManagerEvent]
    }
    

    method onDeleteLayerManagerEvent {layerManagerEvent} {
        ::error [jexception AbstractMethodError onDeleteLayerManagerEvent]
    }
}
jregisterclass {org.allbinary.layer.event.LayerManagerEventListenerInterface} ::LayerManagerEventListenerInterface {::EventListenerInterface}

namespace eval ::LayerManagerEventListenerInterface {
}


