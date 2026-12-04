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
    method initFields_OpenGLStrings {} {
        my jset GL_ERROR_LABEL {}
        my jset SET {}
        my jset GL_ERROR_LABEL "GLError: "
        my jset SET "set(GL10)"
        return
    }

    constructor {} {
        next
        my initFields_OpenGLStrings
    }
    
}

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


