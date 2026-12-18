# Generated Code Do Not Modify
# package org.allbinary.image.opengles

if {[info object isa class ::OpenGLStrings]} {
    oo::define ::OpenGLStrings superclass ::JObject
} else {
oo::class create ::OpenGLStrings {
    superclass ::JObject
}
}

oo::define ::OpenGLStrings {
    method initDefaults_OpenGLStrings {} {
        my variable GL_ERROR_LABEL SET
        set GL_ERROR_LABEL {}
        set SET {}
    }
    method initFields_OpenGLStrings {} {
        my jset GL_ERROR_LABEL "GLError: "
        my jset SET "set(GL10)"
        return
    }

    constructor {} {
        my initDefaults_OpenGLStrings
        next
        my initFields_OpenGLStrings
    }
    
}
jregisterclass {org.allbinary.image.opengles.OpenGLStrings} ::OpenGLStrings

namespace eval ::OpenGLStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLStrings new]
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
        return [::OpenGLStrings::staticGet_instance]
    }
}


