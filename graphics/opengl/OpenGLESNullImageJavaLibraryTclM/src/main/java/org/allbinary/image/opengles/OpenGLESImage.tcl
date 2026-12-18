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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Image}

#OpenGLESNullImageJavaLibrary
if {[info object isa class ::OpenGLESImage]} {
    oo::define ::OpenGLESImage superclass ::Image
} else {
oo::class create ::OpenGLESImage {
    superclass ::Image
}
}

oo::define ::OpenGLESImage {
    method initDefaults_OpenGLESImage {} {
        my variable commonStrings textureFactory openGLBitmap openGLESImageProperties imageProcessor openGLESImageTranslate
        set commonStrings {}
        set textureFactory {}
        set openGLBitmap {}
        set openGLESImageProperties {}
        set imageProcessor {}
        set openGLESImageTranslate {}
    }
    method initFields_OpenGLESImage {} {
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        my jset openGLESImageProperties [::OpenGLESImageProperties new]
        my jset imageProcessor [::OpenGLESImageProcessor::getInstance]
        my jset openGLESImageTranslate [::OpenGLESImageTranslate::getInstance]
        return
    }
    
    constructor {image bitmapFactory textureFactory} {
        my initDefaults_OpenGLESImage
        next
        my initFields_OpenGLESImage
        my jset openGLBitmap [$bitmapFactory createBitmap $image]
        my jset textureFactory $textureFactory
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
            return
        }
        return [next {*}$args]
    }
    

    method initTexture {gl} {
        return false
    }
    
    method drawRegion {args} {
        if {[llength $args] == 9} {
            lassign $args gl viewHeight x_src y_src width height x y z
            return
        }
        return [next {*}$args]
    }
    
    method draw {args} {
        if {[llength $args] == 4} {
            lassign $args gl x y z
            return
        }
        return [next {*}$args]
    }
    

    method getType {} {
        return [::OpenGLESImage::staticGet_TYPE]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESImage} ::OpenGLESImage {::OpenGLSurfaceChangedInterface}

namespace eval ::OpenGLESImage {
    variable NULL_OPENGL_IMAGEValue {}
    variable NULL_OPENGL_IMAGESet 0
    proc staticGet_NULL_OPENGL_IMAGE {} {
        variable NULL_OPENGL_IMAGEValue
        variable NULL_OPENGL_IMAGESet
        if {!$NULL_OPENGL_IMAGESet} {
            set NULL_OPENGL_IMAGESet 1
            set NULL_OPENGL_IMAGEValue [::OpenGLESImage new [::NullImage::staticGet_NULL_IMAGE] [::PlatformBitmapBaseFactory::staticGet_NULL_PLATFORM_BITMAP_BASE_FACTORY] [::PlatformTextureBaseFactory::staticGet_NULL_PLATFORM_TEXTURE_BASE_FACTORY]]
        }
        return $NULL_OPENGL_IMAGEValue
    }
    proc staticSet_NULL_OPENGL_IMAGE {value} {
        variable NULL_OPENGL_IMAGEValue
        variable NULL_OPENGL_IMAGESet
        set NULL_OPENGL_IMAGESet 1
        set NULL_OPENGL_IMAGEValue $value
    }
    variable texture2dListValue {}
    variable texture2dListSet 0
    proc staticGet_texture2dList {} {
        variable texture2dListValue
        variable texture2dListSet
        if {!$texture2dListSet} {
            set texture2dListSet 1
            set texture2dListValue [::BasicArrayListD new]
        }
        return $texture2dListValue
    }
    proc staticSet_texture2dList {value} {
        variable texture2dListValue
        variable texture2dListSet
        set texture2dListSet 1
        set texture2dListValue $value
    }
    variable TYPEValue {}
    variable TYPESet 0
    proc staticGet_TYPE {} {
        variable TYPEValue
        variable TYPESet
        if {!$TYPESet} {
            set TYPESet 1
            set TYPEValue 4
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
}


