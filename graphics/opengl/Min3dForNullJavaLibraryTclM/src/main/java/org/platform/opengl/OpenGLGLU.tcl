# Generated Code Do Not Modify
# package org.platform.opengl

if {[info object isa class ::OpenGLGLU]} {
    oo::define ::OpenGLGLU superclass ::JObject
} else {
oo::class create ::OpenGLGLU {
    superclass ::JObject
}
}

oo::define ::OpenGLGLU {
    method initDefaults_OpenGLGLU {} {
    }
    method initFields_OpenGLGLU {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLGLU
        next
        my initFields_OpenGLGLU
    }
    
    

    method gluLookAt {gl eyeX eyeY eyeZ centerX centerY centerZ upX upY upZ} {
        ::error [jexception RuntimeException {}]
    }
    

    method gluProject {gl objX objY objZ model modelOffset project projectOffset view viewOffset win winOffset} {
        ::error [jexception RuntimeException {}]
    }
    

    method gluUnProject {gl winX winY winZ model modelOffset project projectOffset view viewOffset obj objOffset} {
        ::error [jexception RuntimeException {}]
    }
    

    method glFrustumf {gl lt rt btm top zNear zFar} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.platform.opengl.OpenGLGLU} ::OpenGLGLU

namespace eval ::OpenGLGLU {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLGLU new]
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
        return [::OpenGLGLU::staticGet_instance]
    }
}


