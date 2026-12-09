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
# package org.allbinary.device

if {[info object isa class ::GraphicsInterface]} {
    oo::define ::GraphicsInterface superclass ::JObject
} else {
oo::class create ::GraphicsInterface {
    superclass ::JObject
}
}

oo::define ::GraphicsInterface {
    method initDefaults_GraphicsInterface {} {
    }
    method initFields_GraphicsInterface {} {
        return
    }
    

    method setFontDebug {font fontDebug} {
        ::error [jexception AbstractMethodError setFontDebug]
    }
}
jregisterclass {org.allbinary.device.GraphicsInterface} ::GraphicsInterface

namespace eval ::GraphicsInterface {
}


