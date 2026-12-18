# Generated Code Do Not Modify
# package org.allbinary.device
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Graphics}

if {[info object isa class ::OpenGLESGraphics]} {
    oo::define ::OpenGLESGraphics superclass ::Graphics
} else {
oo::class create ::OpenGLESGraphics {
    superclass ::Graphics
}
}

oo::define ::OpenGLESGraphics {
    method initDefaults_OpenGLESGraphics {} {
        my variable commonStrings gl
        set commonStrings {}
        set gl {}
    }
    method initFields_OpenGLESGraphics {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset gl [::NullGL10::staticGet_NULL_GL10]
        return
    }
    
    constructor {} {
        my initDefaults_OpenGLESGraphics
        next
        my initFields_OpenGLESGraphics
    }
    

    method updateGL {gl} {
    }
    

    method set {gl} {
    }
    
    method init {args} {
        if {[llength $args] == 0} {
            return
        }
        return [next {*}$args]
    }
    

    method update {} {
    }
    

    method setOrthoginalMode {} {
    }
    

    method setCameraMode {} {
    }
    

    method getGl10 {} {
        return [my jget gl]
    }
    

    method setFontDebug {font fontDebug} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.device.OpenGLESGraphics} ::OpenGLESGraphics {::OpenGLSurfaceChangedInterface ::GraphicsInterface}

namespace eval ::OpenGLESGraphics {
}


