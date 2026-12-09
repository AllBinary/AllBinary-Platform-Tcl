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
# package org.allbinary.game.input

if {[info object isa class ::RTSLayerFormFactoryInterface]} {
    oo::define ::RTSLayerFormFactoryInterface superclass ::JObject
} else {
oo::class create ::RTSLayerFormFactoryInterface {
    superclass ::JObject
}
}

oo::define ::RTSLayerFormFactoryInterface {
    method initDefaults_RTSLayerFormFactoryInterface {} {
    }
    method initFields_RTSLayerFormFactoryInterface {} {
        return
    }
    

    method getInstance {rtsLayer} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.game.input.RTSLayerFormFactoryInterface} ::RTSLayerFormFactoryInterface

namespace eval ::RTSLayerFormFactoryInterface {
}


