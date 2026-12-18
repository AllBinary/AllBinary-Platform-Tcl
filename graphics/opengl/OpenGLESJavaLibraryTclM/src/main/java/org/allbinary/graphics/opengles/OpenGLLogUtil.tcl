# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLLogUtil]} {
    oo::define ::OpenGLLogUtil superclass ::JObject
} else {
oo::class create ::OpenGLLogUtil {
    superclass ::JObject
}
}

oo::define ::OpenGLLogUtil {
    method initDefaults_OpenGLLogUtil {} {
        my variable MAX_TEXTURE LOG_ERROR IMAGE
        set MAX_TEXTURE {}
        set LOG_ERROR {}
        set IMAGE {}
    }
    method initFields_OpenGLLogUtil {} {
        my jset MAX_TEXTURE " Max Texture Size: "
        my jset LOG_ERROR "logError"
        my jset IMAGE " Image: "
        return
    }

    constructor {} {
        my initDefaults_OpenGLLogUtil
        next
        my initFields_OpenGLLogUtil
    }
    
    
    method logError {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        set error [$gl glGetError]
        if {[expr {$error != [::GL10::staticGet_GL_NO_ERROR]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::OpenGLStrings::getInstance] jget GL_ERROR_LABEL]
            $stringBuffer appendint $error
            if {[expr {$error == 1281}]} {
                $stringBuffer append [my jget MAX_TEXTURE]
                set maxTextureSize [jarray 1 0 {INT}]
                $gl glGetIntegerv [::GL10::staticGet_GL_MAX_TEXTURE_SIZE] $maxTextureSize 0
                $stringBuffer appendint [$maxTextureSize get 0]
            }
            if {[expr {$error == 1280}]} {
                ::PreLogUtil::put [jstr $stringBuffer] [self] [[::OpenGLStrings::getInstance] jget SET]
            } else {
                ::ForcedLogUtil::log [jstr $stringBuffer] [self]
            }
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args gl image
        set error [$gl glGetError]
        if {[expr {$error != [::GL10::staticGet_GL_NO_ERROR]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::OpenGLStrings::getInstance] jget GL_ERROR_LABEL]
            $stringBuffer appendint $error
            if {[expr {$error == 1281}]} {
                $stringBuffer append [my jget MAX_TEXTURE]
                set maxTextureSize [jarray 1 0 {INT}]
                $gl glGetIntegerv [::GL10::staticGet_GL_MAX_TEXTURE_SIZE] $maxTextureSize 0
                $stringBuffer appendint [$maxTextureSize get 0]
            }
            $stringBuffer append [my jget IMAGE]
            $stringBuffer append [jstr $image]
            ::PreLogUtil::put [jstr $stringBuffer] [self] [my jget LOG_ERROR]
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLLogUtil} ::OpenGLLogUtil

namespace eval ::OpenGLLogUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLLogUtil new]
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
        return [::OpenGLLogUtil::staticGet_instance]
    }
}


