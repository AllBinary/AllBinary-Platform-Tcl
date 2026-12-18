# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLProcessor]} {
    oo::define ::OpenGLProcessor superclass ::JObject
} else {
oo::class create ::OpenGLProcessor {
    superclass ::JObject
}
}

oo::define ::OpenGLProcessor {
    method initDefaults_OpenGLProcessor {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_OpenGLProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_OpenGLProcessor
        next
        my initFields_OpenGLProcessor
    }
    

    method process {gl} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLProcessor} ::OpenGLProcessor

namespace eval ::OpenGLProcessor {
}


