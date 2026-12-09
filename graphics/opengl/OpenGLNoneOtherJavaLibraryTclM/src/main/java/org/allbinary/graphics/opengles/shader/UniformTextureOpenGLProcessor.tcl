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

if {[info object isa class ::UniformTextureOpenGLProcessor]} {
    oo::define ::UniformTextureOpenGLProcessor superclass ::OpenGLObject3dProcessor
} else {
oo::class create ::UniformTextureOpenGLProcessor {
    superclass ::OpenGLObject3dProcessor
}
}

oo::define ::UniformTextureOpenGLProcessor {
    method initDefaults_UniformTextureOpenGLProcessor {} {
    }
    method initFields_UniformTextureOpenGLProcessor {} {
        return
    }
    
    constructor {shaderComposite handleIndex} {
        my initDefaults_UniformTextureOpenGLProcessor
        next
        my initFields_UniformTextureOpenGLProcessor
    }
    
    method process {args} {
        if {[llength $args] == 3} {
            lassign $args gl unused index
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.UniformTextureOpenGLProcessor} ::UniformTextureOpenGLProcessor

namespace eval ::UniformTextureOpenGLProcessor {
}


