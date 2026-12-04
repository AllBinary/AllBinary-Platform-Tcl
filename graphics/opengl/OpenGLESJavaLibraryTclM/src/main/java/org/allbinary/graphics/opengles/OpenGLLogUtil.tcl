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
    method initFields_OpenGLLogUtil {} {
        my jset MAX_TEXTURE {}
        my jset LOG_ERROR {}
        my jset IMAGE {}
        my jset MAX_TEXTURE " Max Texture Size: "
        my jset LOG_ERROR "logError"
        my jset IMAGE " Image: "
        return
    }

    constructor {} {
        next
        my initFields_OpenGLLogUtil
    }
    
    

    method logError {gl} {
        set error [$gl glGetError]
        if {[expr {$error != [::GL10::staticGet_GL_NO_ERROR]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::OpenGLStrings::getInstance] jget GL_ERROR_LABEL]
            $stringBuffer appendint $error
            if {[expr {$error == 1281}]} {
                $stringBuffer append [my jget MAX_TEXTURE]
                set maxTextureSize [jarray 1 0]
                $gl glGetIntegerv [::GL10::staticGet_GL_MAX_TEXTURE_SIZE] $maxTextureSize 0
                $stringBuffer appendint [$maxTextureSize get 0]
            }
            if {[expr {$error == 1280}]} {
                ::PreLogUtil::put [$stringBuffer toString] [self] [[::OpenGLStrings::getInstance] jget SET]
            } else {
                ::ForcedLogUtil::log [$stringBuffer toString] [self]
            }
        }
    }
    

    method logError {gl image} {
        set error [$gl glGetError]
        if {[expr {$error != [::GL10::staticGet_GL_NO_ERROR]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::OpenGLStrings::getInstance] jget GL_ERROR_LABEL]
            $stringBuffer appendint $error
            if {[expr {$error == 1281}]} {
                $stringBuffer append [my jget MAX_TEXTURE]
                set maxTextureSize [jarray 1 0]
                $gl glGetIntegerv [::GL10::staticGet_GL_MAX_TEXTURE_SIZE] $maxTextureSize 0
                $stringBuffer appendint [$maxTextureSize get 0]
            }
            $stringBuffer append [my jget IMAGE]
            $stringBuffer append [$image toString]
            ::PreLogUtil::put [$stringBuffer toString] [self] [my jget LOG_ERROR]
        }
    }
}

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


