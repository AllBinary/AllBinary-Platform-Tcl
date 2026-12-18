# Generated Code Do Not Modify
# package org.platform.opengl
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlatformTextureBaseFactory}

if {[info object isa class ::OpenGLTextureFactory]} {
    oo::define ::OpenGLTextureFactory superclass ::PlatformTextureBaseFactory
} else {
oo::class create ::OpenGLTextureFactory {
    superclass ::PlatformTextureBaseFactory
}
}

oo::define ::OpenGLTextureFactory {
    method initDefaults_OpenGLTextureFactory {} {
        my variable gluUtils
        set gluUtils {}
    }
    method initFields_OpenGLTextureFactory {} {
        my jset gluUtils [::OpenGLGLUUtils::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_OpenGLTextureFactory
        next
        my initFields_OpenGLTextureFactory
    }
    
    method load {args} {
        if {[llength $args] == 6} {
            lassign $args gl target level image border flip
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.platform.opengl.OpenGLTextureFactory} ::OpenGLTextureFactory

namespace eval ::OpenGLTextureFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLTextureFactory new]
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
        return [::OpenGLTextureFactory::staticGet_instance]
    }
}


