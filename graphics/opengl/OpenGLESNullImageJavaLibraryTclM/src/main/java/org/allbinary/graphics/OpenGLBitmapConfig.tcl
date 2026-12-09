# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.graphics

if {[info object isa class ::OpenGLBitmapConfig]} {
    oo::define ::OpenGLBitmapConfig superclass ::JObject
} else {
oo::class create ::OpenGLBitmapConfig {
    superclass ::JObject
}
}

oo::define ::OpenGLBitmapConfig {
    method initDefaults_OpenGLBitmapConfig {} {
        my jset bitmapConfig {}
    }
    method initFields_OpenGLBitmapConfig {} {
        
        return
    }
    
    constructor {bitmapConfig} {
        my initDefaults_OpenGLBitmapConfig
        next
        my initFields_OpenGLBitmapConfig
        my jset bitmapConfig $bitmapConfig
    }
}
jregisterclass {org.allbinary.graphics.OpenGLBitmapConfig} ::OpenGLBitmapConfig

namespace eval ::OpenGLBitmapConfig {
}


