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

#This is not actually VBO impl
if {[info object isa class ::OpenGLESGL11VBOImage]} {
    oo::define ::OpenGLESGL11VBOImage superclass ::OpenGLESImage
} else {
oo::class create ::OpenGLESGL11VBOImage {
    superclass ::OpenGLESImage
}
}

oo::define ::OpenGLESGL11VBOImage {
    method initDefaults_OpenGLESGL11VBOImage {} {
        my variable glUtil textureVertexFloatBuffer regionRectangleFloatArray regionRectangleVertexFloatBuffer regionTextureRectangleFloatArray regionTextureVertexFloatBuffer
        set glUtil {}
        set textureVertexFloatBuffer {}
        set regionRectangleFloatArray {}
        set regionRectangleVertexFloatBuffer {}
        set regionTextureRectangleFloatArray {}
        set regionTextureVertexFloatBuffer {}
    }
    method initFields_OpenGLESGL11VBOImage {} {
        my jset glUtil [::GLUtil::getInstance]
        my jset textureVertexFloatBuffer [[[::ByteBuffer::allocateDirect [jint [expr {[jint [expr {4 * 4}]] * 2}]]] order [::ByteOrder::nativeOrder]] asFloatBuffer]
        my jset regionRectangleFloatArray [jarrayfrom [list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0] {FLOAT}]
        my jset regionRectangleVertexFloatBuffer [[[::ByteBuffer::allocateDirect [jint [expr {[jint [expr {4 * 4}]] * 3}]]] order [::ByteOrder::nativeOrder]] asFloatBuffer]
        my jset regionTextureRectangleFloatArray [jarray 8 0.0 {FLOAT}]
        my jset regionTextureVertexFloatBuffer [[[::ByteBuffer::allocateDirect [jint [expr {[jint [expr {4 * 4}]] * 2}]]] order [::ByteOrder::nativeOrder]] asFloatBuffer]
        return
    }
    
    constructor {image bitmapFactory textureFactory} {
        my initDefaults_OpenGLESGL11VBOImage
        next $image $bitmapFactory $textureFactory
        my initFields_OpenGLESGL11VBOImage
        my initVertices
        [my jget regionRectangleVertexFloatBuffer] put [::FloatBuffer::wrap [my jget regionRectangleFloatArray]]
        [my jget regionTextureVertexFloatBuffer] put [::FloatBuffer::wrap [my jget regionTextureRectangleFloatArray]]
    }
    

    method initVertices {} {
        my variable textureVertexFloatBuffer
        $textureVertexFloatBuffer put 0.0
        $textureVertexFloatBuffer put 1.0
        $textureVertexFloatBuffer put 1.0
        $textureVertexFloatBuffer put 1.0
        $textureVertexFloatBuffer put 0.0
        $textureVertexFloatBuffer put 0.0
        $textureVertexFloatBuffer put 1.0
        $textureVertexFloatBuffer put 0.0
        $textureVertexFloatBuffer rewind
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        set gl10 $gl
        if {[my [jsupermethod [self class] initTexture] $gl10]} {
            [my jget textureFactory] load $gl10 [::GL10::staticGet_GL_TEXTURE_2D] 0 [self] 0 true
            $gl10 glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            [::OpenGLLogUtil::getInstance] logError $gl10 [self]
        }
            return
        }
        return [next {*}$args]
    }
    
    method drawRegion {args} {
        if {[llength $args] == 9} {
            lassign $args gl viewHeight x_src y_src width height x y z
        my variable glUtil regionRectangleFloatArray regionRectangleVertexFloatBuffer regionTextureRectangleFloatArray regionTextureVertexFloatBuffer
        $regionRectangleFloatArray set 0 [expr {double($x)}]
        $regionRectangleFloatArray set 7 [expr {double([jint [expr {$viewHeight - $y}]])}]
        $regionRectangleFloatArray set 1 [expr {[$regionRectangleFloatArray get 7] - $height}]
        $regionRectangleFloatArray set 3 [expr {[expr {double($x)}] + $width}]
        $regionRectangleFloatArray set 4 [$regionRectangleFloatArray get 1]
        $regionRectangleFloatArray set 6 [expr {double($x)}]
        $regionRectangleFloatArray set 9 [$regionRectangleFloatArray get 3]
        $regionRectangleFloatArray set 10 [$regionRectangleFloatArray get 7]
        $regionTextureRectangleFloatArray set 0 [expr {$x_src / [expr {double([my getWidth])}]}]
        $regionTextureRectangleFloatArray set 1 [expr {[expr {$y_src + $height}] / [expr {double([my getHeight])}]}]
        $regionTextureRectangleFloatArray set 2 [expr {[expr {$x_src + $width}] / [expr {double([my getWidth])}]}]
        $regionTextureRectangleFloatArray set 3 [$regionTextureRectangleFloatArray get 1]
        $regionTextureRectangleFloatArray set 4 [$regionTextureRectangleFloatArray get 0]
        $regionTextureRectangleFloatArray set 5 [expr {$y_src / [expr {double([my getHeight])}]}]
        $regionTextureRectangleFloatArray set 6 [$regionTextureRectangleFloatArray get 2]
        $regionTextureRectangleFloatArray set 7 [$regionTextureRectangleFloatArray get 5]
        $glUtil position $regionRectangleVertexFloatBuffer 0
        $gl glVertexPointer 3 [::GL10::staticGet_GL_FLOAT] 0 $regionRectangleVertexFloatBuffer
        $gl glEnableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
        $gl glEnable [::GL10::staticGet_GL_TEXTURE_2D]
        $gl glBindTexture [::GL10::staticGet_GL_TEXTURE_2D] [[my jget openGLESImageProperties] jget textureID]
        $gl glEnableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
        $glUtil position $regionTextureVertexFloatBuffer 0
        $gl glTexCoordPointer 2 [::GL10::staticGet_GL_FLOAT] 0 $regionTextureVertexFloatBuffer
        $gl glDrawArrays [::GL10::staticGet_GL_TRIANGLE_STRIP] 0 4
        $gl glDisableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
        $gl glDisableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
        $gl glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            return
        }
        return [next {*}$args]
    }
    
    method draw {args} {
        if {[llength $args] == 4} {
            lassign $args gl x y z
        my variable glUtil textureVertexFloatBuffer regionRectangleFloatArray regionRectangleVertexFloatBuffer
        $regionRectangleFloatArray set 0 [expr {double($x)}]
        $regionRectangleFloatArray set 7 [expr {double([jint [expr {[[::DisplayInfoSingleton::getInstance] getLastHeight] - $y}]])}]
        $regionRectangleFloatArray set 1 [expr {[$regionRectangleFloatArray get 7] - [expr {double([my getHeight])}]}]
        $regionRectangleFloatArray set 3 [expr {double([jint [expr {$x + [my getWidth]}]])}]
        $regionRectangleFloatArray set 4 [$regionRectangleFloatArray get 1]
        $regionRectangleFloatArray set 6 [expr {double($x)}]
        $regionRectangleFloatArray set 9 [$regionRectangleFloatArray get 3]
        $regionRectangleFloatArray set 10 [$regionRectangleFloatArray get 7]
        $glUtil position $regionRectangleVertexFloatBuffer 0
        $gl glVertexPointer 3 [::GL10::staticGet_GL_FLOAT] 0 $regionRectangleVertexFloatBuffer
        $gl glEnableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
        $gl glEnable [::GL10::staticGet_GL_TEXTURE_2D]
        $gl glBindTexture [::GL10::staticGet_GL_TEXTURE_2D] [[my jget openGLESImageProperties] jget textureID]
        $gl glEnableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
        $glUtil position $textureVertexFloatBuffer 0
        $gl glTexCoordPointer 2 [::GL10::staticGet_GL_FLOAT] 0 $textureVertexFloatBuffer
        $gl glDrawArrays [::GL10::staticGet_GL_TRIANGLE_STRIP] 0 4
        $gl glDisableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
        $gl glDisableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
        $gl glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESGL11VBOImage} ::OpenGLESGL11VBOImage

namespace eval ::OpenGLESGL11VBOImage {
}


