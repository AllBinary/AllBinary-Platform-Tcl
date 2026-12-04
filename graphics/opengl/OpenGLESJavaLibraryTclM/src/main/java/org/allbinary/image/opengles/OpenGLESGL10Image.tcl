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

if {[info object isa class ::OpenGLESGL10Image]} {
    oo::define ::OpenGLESGL10Image superclass ::OpenGLESImage
} else {
oo::class create ::OpenGLESGL10Image {
    superclass ::OpenGLESImage
}
}

oo::define ::OpenGLESGL10Image {
    method initFields_OpenGLESGL10Image {} {
        my jset textureVertexFloatBuffer {}
        my jset realOpenGLESImageDraw {}
        my jset openGLESImageDraw {}
        my jset textureVertexFloatBuffer [[[::ByteBuffer::allocateDirect [jint [expr {[jint [expr {4 * 4}]] * 2}]]] order [::ByteOrder::nativeOrder]] asFloatBuffer]
        my jset realOpenGLESImageDraw [::OpenGLESImageDraw new]
        my jset openGLESImageDraw [::OpenGLESImageDraw::getInstance]
        return
    }
    

    constructor {image bitmapFactory textureFactory} {
        next $image $bitmapFactory $textureFactory
        my initFields_OpenGLESGL10Image
        my initVertices
    }
    

    method initVertices {} {
        [my jget textureVertexFloatBuffer] put 0.0
        [my jget textureVertexFloatBuffer] put 1.0
        [my jget textureVertexFloatBuffer] put 1.0
        [my jget textureVertexFloatBuffer] put 1.0
        [my jget textureVertexFloatBuffer] put 0.0
        [my jget textureVertexFloatBuffer] put 0.0
        [my jget textureVertexFloatBuffer] put 1.0
        [my jget textureVertexFloatBuffer] put 0.0
        [my jget textureVertexFloatBuffer] rewind
    }
    

    method set {gl} {
        set gl10 $gl
        if {[next $gl10]} {
            [my jget textureFactory] load $gl10 [::GL10::staticGet_GL_TEXTURE_2D] 0 [self] 0 true
            $gl10 glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            my jset openGLESImageDraw [my jget realOpenGLESImageDraw]
            [::OpenGLLogUtil::getInstance] logError $gl10 [self]
        }
    }
    

    method drawRegion {gl viewHeight x_src y_src width height x y z} {
        [my jget openGLESImageDraw] drawRegion $gl $viewHeight $x_src $y_src $width $height $x $y $z
    }
    

    method draw {gl x y z} {
        [my jget openGLESImageDraw] draw $gl $x $y $z
    }
}

namespace eval ::OpenGLESGL10Image {
}


