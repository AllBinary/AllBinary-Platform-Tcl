# Generated Code Do Not Modify
# package org.allbinary.graphics
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlatformBitmapBaseFactory}

if {[info object isa class ::OpenGLBitmapFactory]} {
    oo::define ::OpenGLBitmapFactory superclass ::PlatformBitmapBaseFactory
} else {
oo::class create ::OpenGLBitmapFactory {
    superclass ::PlatformBitmapBaseFactory
}
}

oo::define ::OpenGLBitmapFactory {
    method initDefaults_OpenGLBitmapFactory {} {
        my variable ARGB_8888
        set ARGB_8888 {}
    }
    method initFields_OpenGLBitmapFactory {} {
        my jset ARGB_8888 [::OpenGLBitmapConfig new [[::Bitmap::staticGet_Config] jget ARGB_8888]]
        return
    }

    constructor {} {
        my initDefaults_OpenGLBitmapFactory
        next
        my initFields_OpenGLBitmapFactory
    }
    
    
    method createBitmap {args} {
        if {[llength $args] == 3} {
            lassign $args width height config
        return [::OpenGLBitmap new [::Bitmap::createBitmap $width $height [$config jget bitmapConfig]]]
            return
        }
        if {[llength $args] == 1} {
            lassign $args image
        return [::OpenGLBitmap new [$image getBitmap]]
            return
        }
        return [next {*}$args]
    }
    

    method decodeStream {inputStream} {
        return [::OpenGLBitmap new [::BitmapFactory::decodeStream $inputStream]]
    }
    
}
jregisterclass {org.allbinary.graphics.OpenGLBitmapFactory} ::OpenGLBitmapFactory

namespace eval ::OpenGLBitmapFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLBitmapFactory new]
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
        return [::OpenGLBitmapFactory::staticGet_instance]
    }
}


