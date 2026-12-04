# Generated Code Do Not Modify
# package javax.microedition.khronos.egl

if {[info object isa class ::EGLConfig]} {
    oo::define ::EGLConfig superclass ::JObject
} else {
oo::class create ::EGLConfig {
    superclass ::JObject
}
}

oo::define ::EGLConfig {
    method initFields_EGLConfig {} {
        return
    }
    

    constructor {} {
        next
        my initFields_EGLConfig
        error [jexception RuntimeException {}]
    }
}

namespace eval ::EGLConfig {
}


