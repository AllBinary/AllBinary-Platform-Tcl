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

if {[info object isa class ::SelectRTSLayerVisitorFactoryInterface]} {
    oo::define ::SelectRTSLayerVisitorFactoryInterface superclass ::JObject
} else {
oo::class create ::SelectRTSLayerVisitorFactoryInterface {
    superclass ::JObject
}
}

oo::define ::SelectRTSLayerVisitorFactoryInterface {
    method initDefaults_SelectRTSLayerVisitorFactoryInterface {} {
    }
    method initFields_SelectRTSLayerVisitorFactoryInterface {} {
        return
    }
    

    method create {selectedRTSLayersPlayerGameInput} {
        ::error [jexception AbstractMethodError create]
    }
}
jregisterclass {org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface} ::SelectRTSLayerVisitorFactoryInterface

namespace eval ::SelectRTSLayerVisitorFactoryInterface {
}


