# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OpenGLProcessor}

if {[info object isa class ::ShaderOpenGLProcessor]} {
    oo::define ::ShaderOpenGLProcessor superclass ::OpenGLProcessor
} else {
oo::class create ::ShaderOpenGLProcessor {
    superclass ::OpenGLProcessor
}
}

oo::define ::ShaderOpenGLProcessor {
    method initDefaults_ShaderOpenGLProcessor {} {
    }
    method initFields_ShaderOpenGLProcessor {} {
        return
    }
    
    constructor {} {
        my initDefaults_ShaderOpenGLProcessor
        next
        my initFields_ShaderOpenGLProcessor
    }
    

    method process0 {gl} {
    }
    

    method process1 {gl} {
    }
    

    method process {gl} {
    }
    

    method process2 {gl} {
    }
    

    method process3 {gl} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.ShaderOpenGLProcessor} ::ShaderOpenGLProcessor

namespace eval ::ShaderOpenGLProcessor {
}


