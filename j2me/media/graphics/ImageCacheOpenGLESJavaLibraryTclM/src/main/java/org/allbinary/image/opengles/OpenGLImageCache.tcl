#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.image.opengles
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageCache}

#ImageCacheOpenGLESJavaLibrary
if {[info object isa class ::OpenGLImageCache]} {
    oo::define ::OpenGLImageCache superclass ::ImageCache
} else {
oo::class create ::OpenGLImageCache {
    superclass ::ImageCache
}
}

oo::define ::OpenGLImageCache {
    method initFields_OpenGLImageCache {} {
        my jset imageCache {}
        my jset preResourceImageUtil {}
        my jset gl {}
        my jset lock {}
        my jset list {}
        my jset renderer {}
        my jset imageCache [::ImageCacheFactory::getInstance]
        my jset preResourceImageUtil [::PreResourceImageUtil::getInstance]
        my jset gl [::NullGL10::staticGet_NULL_GL10]
        my jset lock [::SynchObject new]
        my jset list [::BasicArrayListD new]
        my jset renderer [::AllBinaryRendererBase3 new]
        return
    }
    

    constructor {} {
        next
        my initFields_OpenGLImageCache
    }
    

    method addListener {renderer} {
        my jset renderer $renderer
    }
    

    method update {gl} {
        my jset gl $gl
        if {1} {
            for {set index [jint [expr {[[my jget list] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set openGLESImage ([[[my jget list] jget objectArray] get $index])
                if {[expr {$openGLESImage ne [::OpenGLESImage::staticGet_NULL_OPENGL_IMAGE]}]} {
                    $openGLESImage set $gl
                }
            }
        }
    }
    

    method createImage {caller width height} {
        set textureSize $width
        if {[expr {$height > $width}]} {
            set textureSize $height
        }
        while {[expr {([jrem $textureSize 4]) != 0}]} {
            jpostincr textureSize 1
        }
        set width $textureSize
        set height $textureSize
        set image2 [[my jget imageCache] get $caller $width $height]
        set image [[my jget preResourceImageUtil] encapsulate $image2]
        if {1} {
            if {[expr {$image ne [::NullImage::staticGet_NULL_IMAGE]}]} {
                [my jget list] add $image
            }
        }
        return $image
    }
    

    method createImageFromInputStream {key inputStream} {
        set cachedImage [[my jget imageCache] getWithKey $key]
        set image [[my jget preResourceImageUtil] encapsulate $cachedImage]
        if {1} {
            if {[expr {$image ne [::NullImage::staticGet_NULL_IMAGE]}]} {
                [my jget list] add $image
            }
        }
        return $image
    }
    

    method getGlP {} {
        return [my jget gl]
    }
    

    method init {image} {
        try {
            if {1} {
                if {[[my jget list] contains $image]} {
                    error [jexception RuntimeException {}]
                }
                [my jget list] add $image
            }
            [my jget renderer] add $image
        } on error {e} {
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget INIT] $e
        }
    }
}

namespace eval ::OpenGLImageCache {
}


