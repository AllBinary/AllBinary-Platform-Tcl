# Generated Code Do Not Modify
# package org.platform.opengl

if {[info object isa class ::OpenGLGLUUtils]} {
    oo::define ::OpenGLGLUUtils superclass ::JObject
} else {
oo::class create ::OpenGLGLUUtils {
    superclass ::JObject
}
}

oo::define ::OpenGLGLUUtils {
    method initFields_OpenGLGLUUtils {} {
        return
    }

    constructor {} {
        next
        my initFields_OpenGLGLUUtils
    }
    
    

    method makeByteBuffer {bmp flip} {
        error [jexception RuntimeException {}]
    }
    

    method texImage2D {gl glVersion target level generateMipMap openGLESImage border flip} {
        error [jexception RuntimeException {}]
    }
    

    method texImage2D {gl glVersion target level generateMipMap bitmap border flip} {
        error [jexception RuntimeException {}]
    }
}

namespace eval ::OpenGLGLUUtils {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLGLUUtils new]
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
        return [::OpenGLGLUUtils::staticGet_instance]
    }
}


