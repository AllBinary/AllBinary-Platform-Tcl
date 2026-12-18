# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

if {[info object isa class ::OpenGLObject3dProcessor]} {
    oo::define ::OpenGLObject3dProcessor superclass ::JObject
} else {
oo::class create ::OpenGLObject3dProcessor {
    superclass ::JObject
}
}

oo::define ::OpenGLObject3dProcessor {
    method initDefaults_OpenGLObject3dProcessor {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_OpenGLObject3dProcessor {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_OpenGLObject3dProcessor
        next
        my initFields_OpenGLObject3dProcessor
    }
    
    method process {args} {
        if {[llength $args] == 2} {
            lassign $args gl object3d
            return
        }
        if {[llength $args] == 3} {
            lassign $args gl object3d index
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.shader.OpenGLObject3dProcessor} ::OpenGLObject3dProcessor

namespace eval ::OpenGLObject3dProcessor {
}


