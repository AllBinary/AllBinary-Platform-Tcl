# Generated Code Do Not Modify
# package org.allbinary.graphics
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlatformBitmapBase}

if {[info object isa class ::OpenGLBitmap]} {
    oo::define ::OpenGLBitmap superclass ::PlatformBitmapBase
} else {
oo::class create ::OpenGLBitmap {
    superclass ::PlatformBitmapBase
}
}

oo::define ::OpenGLBitmap {
    method initDefaults_OpenGLBitmap {} {
        my variable bitmap
        set bitmap {}
    }
    method initFields_OpenGLBitmap {} {
        
        return
    }
    
    constructor {bitmap} {
        my initDefaults_OpenGLBitmap
        next
        my jset bitmap $bitmap
    }
    

    method getPixels {pixels offset stride x y width height} {
        [my jget bitmap] getPixels $pixels $offset $stride $x $y $width $height
    }
    

    method setPixels {pixels offset stride x y width height} {
        [my jget bitmap] setPixels $pixels $offset $stride $x $y $width $height
    }
    

    method getWidth {} {
        return [[my jget bitmap] getWidth]
    }
    

    method getHeight {} {
        return [[my jget bitmap] getHeight]
    }
    

    method recycle {} {
        [my jget bitmap] recycle
    }
}
jregisterclass {org.allbinary.graphics.OpenGLBitmap} ::OpenGLBitmap

namespace eval ::OpenGLBitmap {
}


