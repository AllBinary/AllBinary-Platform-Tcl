# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.image.opengles

if {[info object isa class ::OpenGLESImageProperties]} {
    oo::define ::OpenGLESImageProperties superclass ::JObject
} else {
oo::class create ::OpenGLESImageProperties {
    superclass ::JObject
}
}

oo::define ::OpenGLESImageProperties {
    method initDefaults_OpenGLESImageProperties {} {
        my variable textureID scaleX scaleY scaleX2 scaleY2 angle redf greenf bluef alphaf
        set textureID 0
        set scaleX 0.0
        set scaleY 0.0
        set scaleX2 0.0
        set scaleY2 0.0
        set angle 0
        set redf 0.0
        set greenf 0.0
        set bluef 0.0
        set alphaf 0.0
    }
    method initFields_OpenGLESImageProperties {} {
        my jset textureID [expr {-1}]
        my jset scaleX 1.0
        my jset scaleY 1.0
        my jset scaleX2 1.0
        my jset scaleY2 1.0
        
        my jset redf 1.0
        my jset greenf 1.0
        my jset bluef 1.0
        my jset alphaf 1.0
        return
    }

    constructor {} {
        my initDefaults_OpenGLESImageProperties
        next
        my initFields_OpenGLESImageProperties
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESImageProperties} ::OpenGLESImageProperties

namespace eval ::OpenGLESImageProperties {
}


