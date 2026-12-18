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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OpenGLESImage}

#Many devices don't support this even though it is supposed to
if {[info object isa class ::OpenGLESGL11ExtImage]} {
    oo::define ::OpenGLESGL11ExtImage superclass ::OpenGLESImage
} else {
oo::class create ::OpenGLESGL11ExtImage {
    superclass ::OpenGLESImage
}
}

oo::define ::OpenGLESGL11ExtImage {
    method initDefaults_OpenGLESGL11ExtImage {} {
        my variable logUtil a rectangle
        set logUtil {}
        set a 0
        set rectangle {}
    }
    method initFields_OpenGLESGL11ExtImage {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {image bitmapFactory textureFactory} {
        my initDefaults_OpenGLESGL11ExtImage
        next $image $bitmapFactory $textureFactory
        my initFields_OpenGLESGL11ExtImage
        my onDisplayChangeEvent [[::DisplayInfoSingleton::getInstance] jget displayChangeEvent]
        my jset rectangle [jarrayfrom [list 0 [my getHeight] [my getWidth] [expr {-[my getHeight]}]] {INT}]
    }
    

    method onDisplayChangeEvent {displayChangeEvent} {
        my variable logUtil
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] "onResize"
            my jset a [jint [expr {[[::DisplayInfoSingleton::getInstance] getLastHeight] - [my getHeight]}]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "onResize" $e
        }
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        my onDisplayChangeEvent [[::DisplayInfoSingleton::getInstance] jget displayChangeEvent]
        set gl11 $gl
        if {[my [jsupermethod [self class] initTexture] $gl11]} {
            [my jget textureFactory] load $gl11 [::GL10::staticGet_GL_TEXTURE_2D] 0 [self] 0 true
            $gl11 glTexParameteriv [::GL10::staticGet_GL_TEXTURE_2D] [::GL11Ext::staticGet_GL_TEXTURE_CROP_RECT_OES] [my jget rectangle] 0
            $gl11 glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            [::OpenGLLogUtil::getInstance] logError $gl11 [self]
        }
            return
        }
        return [next {*}$args]
    }
    
    method draw {args} {
        if {[llength $args] == 4} {
            lassign $args gl x y z
        $gl glEnable [::GL10::staticGet_GL_TEXTURE_2D]
        $gl glBindTexture [::GL10::staticGet_GL_TEXTURE_2D] [[my jget openGLESImageProperties] jget textureID]
        set gl11Ext $gl
        $gl11Ext glDrawTexfOES [expr {double($x)}] [expr {double([jint [expr {[my jget a] - $y}]])}] [expr {double($z)}] [expr {double([my getWidth])}] [expr {double([my getHeight])}]
        $gl glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESGL11ExtImage} ::OpenGLESGL11ExtImage

namespace eval ::OpenGLESGL11ExtImage {
}


