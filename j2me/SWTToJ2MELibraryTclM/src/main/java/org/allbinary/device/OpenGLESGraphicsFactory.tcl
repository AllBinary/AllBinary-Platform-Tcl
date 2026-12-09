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

if {[info object isa class ::OpenGLESGraphicsFactory]} {
    oo::define ::OpenGLESGraphicsFactory superclass ::JObject
} else {
oo::class create ::OpenGLESGraphicsFactory {
    superclass ::JObject
}
}

oo::define ::OpenGLESGraphicsFactory {
    method initDefaults_OpenGLESGraphicsFactory {} {
    }
    method initFields_OpenGLESGraphicsFactory {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLESGraphicsFactory
        next
        my initFields_OpenGLESGraphicsFactory
    }
    

    method getOpenGLESGraphicsInstance {} {
        return {}
    }
}
jregisterclass {org.allbinary.device.OpenGLESGraphicsFactory} ::OpenGLESGraphicsFactory

namespace eval ::OpenGLESGraphicsFactory {
}


