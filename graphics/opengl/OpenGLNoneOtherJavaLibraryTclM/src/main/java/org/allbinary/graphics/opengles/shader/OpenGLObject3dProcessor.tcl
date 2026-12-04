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
    method initFields_OpenGLObject3dProcessor {} {
        my jset commonStrings {}
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        next
        my initFields_OpenGLObject3dProcessor
    }
    

    method process {gl object3d} {
    }
    

    method process {gl object3d index} {
    }
}

namespace eval ::OpenGLObject3dProcessor {
}


