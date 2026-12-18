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
    method initDefaults_OpenGLImageCache {} {
        my variable imageCache preResourceImageUtil gl lock list renderer
        set imageCache {}
        set preResourceImageUtil {}
        set gl {}
        set lock {}
        set list {}
        set renderer {}
    }
    method initFields_OpenGLImageCache {} {
        my jset imageCache [::ImageCacheFactory::getInstance]
        my jset preResourceImageUtil [::PreResourceImageUtil::getInstance]
        my jset gl [::NullGL10::staticGet_NULL_GL10]
        my jset lock [::SynchObject new]
        my jset list [::BasicArrayListD new]
        my jset renderer [::AllBinaryRendererBase3 new]
        return
    }
    
    constructor {} {
        my initDefaults_OpenGLImageCache
        next
        my initFields_OpenGLImageCache
    }
    

    method addListener {renderer} {
        my jset renderer $renderer
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        my variable list
        my jset gl $gl
        set jmonitorN77568 [my jget lock]
        ::JThreads::enter $jmonitorN77568
        try {
            for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set openGLESImage [[$list jget objectArray] get $index]
                if {[expr {$openGLESImage ne [::OpenGLESImage::staticGet_NULL_OPENGL_IMAGE]}]} {
                    $openGLESImage set $gl
                }
            }
        } finally {::JThreads::leave $jmonitorN77568}
            return
        }
        return [next {*}$args]
    }
    
    method createImage {args} {
        if {[llength $args] == 3} {
            lassign $args caller width height
        set textureSize $width
        if {[expr {$height > $width}]} {
            set textureSize $height
        }
        while {[expr {[jrem $textureSize 4] != 0}]} {
            jpostincr textureSize 1
        }
        set width $textureSize
        set height $textureSize
        set image2 [[my jget imageCache] get $caller $width $height]
        set image [[my jget preResourceImageUtil] encapsulate $image2]
        set jmonitorN78232 [my jget lock]
        ::JThreads::enter $jmonitorN78232
        try {
            if {[expr {$image ne [::NullImage::staticGet_NULL_IMAGE]}]} {
                [my jget list] add $image
            }
        } finally {::JThreads::leave $jmonitorN78232}
        return $image
            return
        }
        return [next {*}$args]
    }
    
    method createImageFromInputStream {args} {
        if {[llength $args] == 2} {
            lassign $args key inputStream
        set cachedImage [[my jget imageCache] getWithKey $key]
        set image [[my jget preResourceImageUtil] encapsulate $cachedImage]
        set jmonitorN78581 [my jget lock]
        ::JThreads::enter $jmonitorN78581
        try {
            if {[expr {$image ne [::NullImage::staticGet_NULL_IMAGE]}]} {
                [my jget list] add $image
            }
        } finally {::JThreads::leave $jmonitorN78581}
        return $image
            return
        }
        return [next {*}$args]
    }
    

    method getGlP {} {
        return [my jget gl]
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args image
        my variable list
        try {
            set jmonitorN78853 [my jget lock]
            ::JThreads::enter $jmonitorN78853
            try {
                if {[$list contains $image]} {
                    ::error [jexception RuntimeException {}]
                }
                $list add $image
            } finally {::JThreads::leave $jmonitorN78853}
            [my jget renderer] add $image
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget INIT] $e
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLImageCache} ::OpenGLImageCache

namespace eval ::OpenGLImageCache {
}


