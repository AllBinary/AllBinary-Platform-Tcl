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
# package org.allbinary.graphics.opengles.shader
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OpenGLObject3dProcessor}

if {[info object isa class ::UniformCameraPositionOpenGLProcessor]} {
    oo::define ::UniformCameraPositionOpenGLProcessor superclass ::OpenGLObject3dProcessor
} else {
oo::class create ::UniformCameraPositionOpenGLProcessor {
    superclass ::OpenGLObject3dProcessor
}
}

oo::define ::UniformCameraPositionOpenGLProcessor {
    method initDefaults_UniformCameraPositionOpenGLProcessor {} {
    }
    method initFields_UniformCameraPositionOpenGLProcessor {} {
        return
    }
    
    constructor {shaderComposite handleIndex} {
        my initDefaults_UniformCameraPositionOpenGLProcessor
        next
        my initFields_UniformCameraPositionOpenGLProcessor
    }
    
    method process {args} {
        if {[llength $args] == 2} {
            lassign $args gl anyType
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.UniformCameraPositionOpenGLProcessor} ::UniformCameraPositionOpenGLProcessor

namespace eval ::UniformCameraPositionOpenGLProcessor {
}


