# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::RTSPlayerLayerInterface]} {
    oo::define ::RTSPlayerLayerInterface superclass ::JObject
} else {
oo::class create ::RTSPlayerLayerInterface {
    superclass ::JObject
}
}

oo::define ::RTSPlayerLayerInterface {
    method initDefaults_RTSPlayerLayerInterface {} {
    }
    method initFields_RTSPlayerLayerInterface {} {
        return
    }
    

    method getCapital {} {
        ::error [jexception AbstractMethodError getCapital]
    }
    

    method getRTSFormInput {} {
        ::error [jexception AbstractMethodError getRTSFormInput]
    }
    
    method add {args} {
        if {[llength $args] == 1} {
            lassign $args sound
        ::error [jexception AbstractMethodError add]
            return
        }
        return [next {*}$args]
    }
    

    method getPlayerOwnedRTSLayers {} {
        ::error [jexception AbstractMethodError getPlayerOwnedRTSLayers]
    }
    

    method implmentsArtificialIntelligenceCompositeInterface {} {
        ::error [jexception AbstractMethodError implmentsArtificialIntelligenceCompositeInterface]
    }
}
jregisterclass {org.allbinary.game.layer.RTSPlayerLayerInterface} ::RTSPlayerLayerInterface {::GameNotificationHudCompositeInterface ::BuildMenuCompositeInterface ::PlayerGameInputCompositeInterface ::DestroyedEventListenerInterface ::TickableInterface ::PathFindingLayerInterface}

namespace eval ::RTSPlayerLayerInterface {
}


