# Generated Code Do Not Modify
# package org.allbinary.device

if {[info object isa class ::OpenGLESNullGraphicsFactory]} {
    oo::define ::OpenGLESNullGraphicsFactory superclass ::JObject
} else {
oo::class create ::OpenGLESNullGraphicsFactory {
    superclass ::JObject
}
}

oo::define ::OpenGLESNullGraphicsFactory {
    method initDefaults_OpenGLESNullGraphicsFactory {} {
    }
    method initFields_OpenGLESNullGraphicsFactory {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLESNullGraphicsFactory
        next
        my initFields_OpenGLESNullGraphicsFactory
    }
    
}
jregisterclass {org.allbinary.device.OpenGLESNullGraphicsFactory} ::OpenGLESNullGraphicsFactory

namespace eval ::OpenGLESNullGraphicsFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLESGraphics new]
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
        return [::OpenGLESNullGraphicsFactory::staticGet_instance]
    }
}


