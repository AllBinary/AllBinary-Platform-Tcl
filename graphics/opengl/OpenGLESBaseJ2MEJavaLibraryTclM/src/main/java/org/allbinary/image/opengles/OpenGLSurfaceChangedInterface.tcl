# Generated Code Do Not Modify
# package org.allbinary.image.opengles

if {[info object isa class ::OpenGLSurfaceChangedInterface]} {
    oo::define ::OpenGLSurfaceChangedInterface superclass ::JObject
} else {
oo::class create ::OpenGLSurfaceChangedInterface {
    superclass ::JObject
}
}

oo::define ::OpenGLSurfaceChangedInterface {
    method initFields_OpenGLSurfaceChangedInterface {} {
        return
    }
    

    method set {gl} {
        error [jexception AbstractMethodError set]
    }
}

namespace eval ::OpenGLSurfaceChangedInterface {
}


