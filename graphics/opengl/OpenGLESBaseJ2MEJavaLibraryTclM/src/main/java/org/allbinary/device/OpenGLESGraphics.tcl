# Generated Code Do Not Modify
# package org.allbinary.device

if {[info object isa class ::OpenGLESGraphics]} {
    oo::define ::OpenGLESGraphics superclass ::JObject
} else {
oo::class create ::OpenGLESGraphics {
    superclass ::JObject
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
    

    method init {} {
    }
    

    method update {} {
    }
    

    method setOrthoginalMode {} {
    }
    

    method setCameraMode {} {
    }
    

    method getGlP {} {
        return [my jget gl]
    }
    

    method setFontDebug {font fontDebug} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.device.OpenGLESGraphics} ::OpenGLESGraphics {::OpenGLSurfaceChangedInterface ::GraphicsInterface}

namespace eval ::OpenGLESGraphics {
}


