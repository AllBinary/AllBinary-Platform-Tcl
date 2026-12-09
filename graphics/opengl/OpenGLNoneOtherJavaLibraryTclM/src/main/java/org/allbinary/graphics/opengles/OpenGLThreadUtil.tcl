# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLThreadUtil]} {
    oo::define ::OpenGLThreadUtil superclass ::JObject
} else {
oo::class create ::OpenGLThreadUtil {
    superclass ::JObject
}
}

oo::define ::OpenGLThreadUtil {
    method initDefaults_OpenGLThreadUtil {} {
    }
    method initFields_OpenGLThreadUtil {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLThreadUtil
        next
        my initFields_OpenGLThreadUtil
    }
    
    

    method set {glSurfaceView} {
    }
    

    method onPause {} {
    }
    

    method onResume {} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLThreadUtil} ::OpenGLThreadUtil

namespace eval ::OpenGLThreadUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLThreadUtil new]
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
        return [::OpenGLThreadUtil::staticGet_instance]
    }
}


