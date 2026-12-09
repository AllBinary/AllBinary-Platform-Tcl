# Generated Code Do Not Modify
# package org.allbinary.device

if {[info object isa class ::OpenGLESGraphicsFactory]} {
    oo::define ::OpenGLESGraphicsFactory superclass ::JObject
} else {
oo::class create ::OpenGLESGraphicsFactory {
    superclass ::JObject
}
}

oo::define ::OpenGLESGraphicsFactory {
    method initDefaults_OpenGLESGraphicsFactory {} {
    }
    method initFields_OpenGLESGraphicsFactory {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLESGraphicsFactory
        next
        my initFields_OpenGLESGraphicsFactory
    }
    

    method getOpenGLESGraphicsInstance {} {
        return [::OpenGLESNullGraphicsFactory::getInstance]
    }
}
jregisterclass {org.allbinary.device.OpenGLESGraphicsFactory} ::OpenGLESGraphicsFactory

namespace eval ::OpenGLESGraphicsFactory {
}


