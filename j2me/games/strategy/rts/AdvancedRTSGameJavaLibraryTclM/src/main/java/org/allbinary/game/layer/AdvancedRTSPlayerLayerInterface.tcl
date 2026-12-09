# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

if {[info object isa class ::AdvancedRTSPlayerLayerInterface]} {
    oo::define ::AdvancedRTSPlayerLayerInterface superclass ::JObject
} else {
oo::class create ::AdvancedRTSPlayerLayerInterface {
    superclass ::JObject
}
}

oo::define ::AdvancedRTSPlayerLayerInterface {
    method initDefaults_AdvancedRTSPlayerLayerInterface {} {
    }
    method initFields_AdvancedRTSPlayerLayerInterface {} {
        return
    }
    

    method getAdvancedPlayerOwnedRTSLayers {} {
        ::error [jexception AbstractMethodError getAdvancedPlayerOwnedRTSLayers]
    }
    

    method isLocalPlayer {} {
        ::error [jexception AbstractMethodError isLocalPlayer]
    }
    

    method getGameType {} {
        ::error [jexception AbstractMethodError getGameType]
    }
    

    method getDecalBasicColor {} {
        ::error [jexception AbstractMethodError getDecalBasicColor]
    }
}
jregisterclass {org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface} ::AdvancedRTSPlayerLayerInterface {::RTSPlayerLayerInterface}

namespace eval ::AdvancedRTSPlayerLayerInterface {
}


