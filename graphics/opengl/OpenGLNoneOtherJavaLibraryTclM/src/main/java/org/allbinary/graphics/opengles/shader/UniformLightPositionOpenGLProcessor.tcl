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

if {[info object isa class ::UniformLightPositionOpenGLProcessor]} {
    oo::define ::UniformLightPositionOpenGLProcessor superclass ::OpenGLObject3dProcessor
} else {
oo::class create ::UniformLightPositionOpenGLProcessor {
    superclass ::OpenGLObject3dProcessor
}
}

oo::define ::UniformLightPositionOpenGLProcessor {
    method initDefaults_UniformLightPositionOpenGLProcessor {} {
    }
    method initFields_UniformLightPositionOpenGLProcessor {} {
        return
    }
    
    constructor {shaderComposite handleIndex} {
        my initDefaults_UniformLightPositionOpenGLProcessor
        next
        my initFields_UniformLightPositionOpenGLProcessor
    }
    
    method process {args} {
        if {[llength $args] == 2} {
            lassign $args gl unused
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.UniformLightPositionOpenGLProcessor} ::UniformLightPositionOpenGLProcessor

namespace eval ::UniformLightPositionOpenGLProcessor {
}


