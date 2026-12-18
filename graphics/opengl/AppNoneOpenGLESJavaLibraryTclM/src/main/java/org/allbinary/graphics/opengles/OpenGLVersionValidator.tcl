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
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLVersionValidator]} {
    oo::define ::OpenGLVersionValidator superclass ::JObject
} else {
oo::class create ::OpenGLVersionValidator {
    superclass ::JObject
}
}

oo::define ::OpenGLVersionValidator {
    method initDefaults_OpenGLVersionValidator {} {
        my variable EGL_CONTEXT_CLIENT_VERSION_VALUE
        set EGL_CONTEXT_CLIENT_VERSION_VALUE 0
    }
    method initFields_OpenGLVersionValidator {} {
        my jset EGL_CONTEXT_CLIENT_VERSION_VALUE [expr {-1}]
        return
    }

    constructor {} {
        my initDefaults_OpenGLVersionValidator
        next
        my initFields_OpenGLVersionValidator
    }
    
    

    method isGL31OrHigher {} {
        return false
    }
    

    method isAvailable {glVersionRequired} {
        return false
    }
    

    method setShaderComposite {shaderComposite anyType} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLVersionValidator} ::OpenGLVersionValidator

namespace eval ::OpenGLVersionValidator {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLVersionValidator new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::OpenGLVersionValidator::staticGet_instance]
    }
}


