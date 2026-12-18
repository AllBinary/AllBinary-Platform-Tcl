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
        my variable image
        set image {}
    }
    method initFields_OpenGLBitmap {} {
        
        return
    }
    
    constructor {bitmap} {
        my initDefaults_OpenGLBitmap
        next
        my jset image $bitmap
    }
    
    method getImage {args} {
        if {[llength $args] == 0} {
        return [my jget image]
            return
        }
        return [next {*}$args]
    }
    

    method getDepth {} {
        my variable image
        if {[$image isMutable]} {
            set mutableImage $image
            return [$mutableImage getDepth]
        } else {
            set immutableImage $image
            return [$immutableImage getDepth]
        }
    }
    
    method getPixels {args} {
        if {[llength $args] == 7} {
            lassign $args pixels offset stride x y width height
        my variable image
        if {[$image isMutable]} {
            set mutableImage $image
            $mutableImage getRGB $pixels $offset $stride $x $y $width $height
        } else {
            set immutableImage $image
            $immutableImage getRGB $pixels $offset $stride $x $y $width $height
        }
            return
        }
        return [next {*}$args]
    }
    
    method setPixels {args} {
        if {[llength $args] == 7} {
            lassign $args pixels offset stride x y width height
        [my jget image] setRGB2 $pixels $offset $height $x $y $width $height
            return
        }
        return [next {*}$args]
    }
    
    method getWidth {args} {
        if {[llength $args] == 0} {
        return [[my jget image] getWidth]
            return
        }
        return [next {*}$args]
    }
    
    method getHeight {args} {
        if {[llength $args] == 0} {
        return [[my jget image] getHeight]
            return
        }
        return [next {*}$args]
    }
    

    method recycle {} {
        [::DisposalUtil::getInstance] disposeImage [my jget image]
    }
}
jregisterclass {org.allbinary.graphics.OpenGLBitmap} ::OpenGLBitmap

namespace eval ::OpenGLBitmap {
}


