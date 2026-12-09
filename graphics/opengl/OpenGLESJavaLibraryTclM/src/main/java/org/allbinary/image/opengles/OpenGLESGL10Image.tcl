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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OpenGLESImage ::OpenGLESImageDraw}

if {[info object isa class ::OpenGLESGL10Image]} {
    oo::define ::OpenGLESGL10Image superclass ::OpenGLESImage
} else {
oo::class create ::OpenGLESGL10Image {
    superclass ::OpenGLESImage
}
}

oo::define ::OpenGLESGL10Image {
    method initDefaults_OpenGLESGL10Image {} {
        my jset textureVertexFloatBuffer {}
        my jset realOpenGLESImageDraw {}
        my jset openGLESImageDraw {}
    }
    method initFields_OpenGLESGL10Image {} {
        my jset textureVertexFloatBuffer [[[::ByteBuffer::allocateDirect [jint [expr {[jint [expr {4 * 4}]] * 2}]]] order [::ByteOrder::nativeOrder]] asFloatBuffer]
        my jset realOpenGLESImageDraw [::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 new [self]]
        my jset openGLESImageDraw [::OpenGLESImageDraw::getInstance]
        return
    }
    
    constructor {image bitmapFactory textureFactory} {
        my initDefaults_OpenGLESGL10Image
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
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        set gl10 $gl
        if {[my [jsupermethod [self class] initTexture] $gl10]} {
            [my jget textureFactory] load $gl10 [::GL10::staticGet_GL_TEXTURE_2D] 0 [self] 0 true
            $gl10 glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            my jset openGLESImageDraw [my jget realOpenGLESImageDraw]
            [::OpenGLLogUtil::getInstance] logError $gl10 [self]
        }
            return
        }
        return [next {*}$args]
    }
    
    method drawRegion {args} {
        if {[llength $args] == 9} {
            lassign $args gl viewHeight x_src y_src width height x y z
        [my jget openGLESImageDraw] drawRegion $gl $viewHeight $x_src $y_src $width $height $x $y $z
            return
        }
        return [next {*}$args]
    }
    
    method draw {args} {
        if {[llength $args] == 4} {
            lassign $args gl x y z
        [my jget openGLESImageDraw] draw $gl $x $y $z
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESGL10Image} ::OpenGLESGL10Image

namespace eval ::OpenGLESGL10Image {
}

if {[info object isa class ::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1]} {
    oo::define ::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 superclass ::OpenGLESImageDraw
} else {
oo::class create ::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 {
    superclass ::OpenGLESImageDraw
}
}

oo::define ::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 {
    method initDefaults_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 {} {
        my jset jouter {}
        my jset glUtil {}
        my jset displayInfoSingleton {}
        my jset textureVertexFloatBuffer {}
        my jset regionTextureRectangleFloatArray {}
        my jset regionTextureVertexFloatBuffer {}
        my jset regionRectangleFloatArray {}
        my jset regionRectangleVertexFloatBuffer {}
        my jset openGLESImageProperties {}
    }
    method initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 {} {
            
            
            
            
            
            
            
            
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1
            next
            my initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1
            my jset jouter $jouter
            my jset glUtil [::GLUtil::getInstance]
            my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
            my jset textureVertexFloatBuffer [$jouter jget textureVertexFloatBuffer]
            my jset regionTextureRectangleFloatArray [jarray 8 0.0 {FLOAT}]
            my jset regionTextureVertexFloatBuffer [[[::ByteBuffer::allocateDirect [jint [expr {[jint [expr {4 * 4}]] * 2}]]] order [::ByteOrder::nativeOrder]] asFloatBuffer]
            my jset regionRectangleFloatArray [jarrayfrom [list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0] {}]
            my jset regionRectangleVertexFloatBuffer [[[::ByteBuffer::allocateDirect [jint [expr {[jint [expr {4 * 4}]] * 3}]]] order [::ByteOrder::nativeOrder]] asFloatBuffer]
            my jset openGLESImageProperties [$jouter jget openGLESImageProperties]
        }
        
        method drawRegion {args} {
        if {[llength $args] == 9} {
            lassign $args gl viewHeight x_src y_src width height x y z
            set imageWidth [[my jget jouter] getWidth]
            set imageHeight [[my jget jouter] getHeight]
            [my jget regionRectangleFloatArray] set 7 [expr {double($viewHeight)}]
            [my jget regionRectangleFloatArray] set 1 [expr {[[my jget regionRectangleFloatArray] get 7] - $height}]
            [my jget regionRectangleFloatArray] set 3 $width
            [my jget regionRectangleFloatArray] set 4 [[my jget regionRectangleFloatArray] get 1]
            [my jget regionRectangleFloatArray] set 9 [[my jget regionRectangleFloatArray] get 3]
            [my jget regionRectangleFloatArray] set 10 [[my jget regionRectangleFloatArray] get 7]
            [my jget regionTextureRectangleFloatArray] set 0 [expr {$x_src / [expr {double($imageWidth)}]}]
            [my jget regionTextureRectangleFloatArray] set 1 [expr {[expr {$y_src + $height}] / [expr {double($imageHeight)}]}]
            [my jget regionTextureRectangleFloatArray] set 2 [expr {[expr {$x_src + $width}] / [expr {double($imageWidth)}]}]
            [my jget regionTextureRectangleFloatArray] set 3 [[my jget regionTextureRectangleFloatArray] get 1]
            [my jget regionTextureRectangleFloatArray] set 4 [[my jget regionTextureRectangleFloatArray] get 0]
            [my jget regionTextureRectangleFloatArray] set 5 [expr {$y_src / [expr {double($imageHeight)}]}]
            [my jget regionTextureRectangleFloatArray] set 6 [[my jget regionTextureRectangleFloatArray] get 2]
            [my jget regionTextureRectangleFloatArray] set 7 [[my jget regionTextureRectangleFloatArray] get 5]
            set u_center [expr {[expr {[[my jget regionTextureRectangleFloatArray] get 0] + [[my jget regionTextureRectangleFloatArray] get 2]}] / 2.0}]
            set v_center [expr {[expr {[[my jget regionTextureRectangleFloatArray] get 5] + [[my jget regionTextureRectangleFloatArray] get 1]}] / 2.0}]
            [my jget glUtil] rotateUVs [my jget regionTextureRectangleFloatArray] [expr {double([expr {-[[my jget openGLESImageProperties] jget angle]}])}] $u_center $v_center
            $gl glPushMatrix
            set imageProcessor [[my jget jouter] jget imageProcessor]
            [[my jget jouter] jget openGLESImageTranslate] translate $gl [my jget jouter] [expr {double($x)}] [expr {double([expr {-$y}])}]
            $imageProcessor scale $gl [[my jget openGLESImageProperties] jget scaleX] [[my jget openGLESImageProperties] jget scaleY]
            $imageProcessor colorMask $gl [[my jget openGLESImageProperties] jget redf] [[my jget openGLESImageProperties] jget greenf] [[my jget openGLESImageProperties] jget bluef] [[my jget openGLESImageProperties] jget alphaf]
            [[my jget jouter] jget openGLESImageTranslate] translate2 $gl [my jget jouter]
            [my jget regionRectangleVertexFloatBuffer] put [my jget regionRectangleFloatArray]
            [my jget glUtil] position [my jget regionRectangleVertexFloatBuffer] 0
            $gl glVertexPointer 3 [::GL10::staticGet_GL_FLOAT] 0 [my jget regionRectangleVertexFloatBuffer]
            $gl glEnableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
            $gl glEnable [::GL10::staticGet_GL_TEXTURE_2D]
            $gl glBindTexture [::GL10::staticGet_GL_TEXTURE_2D] [[my jget openGLESImageProperties] jget textureID]
            $gl glEnableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
            [my jget regionTextureVertexFloatBuffer] put [my jget regionTextureRectangleFloatArray]
            [my jget glUtil] position [my jget regionTextureVertexFloatBuffer] 0
            $gl glTexCoordPointer 2 [::GL10::staticGet_GL_FLOAT] 0 [my jget regionTextureVertexFloatBuffer]
            $gl glDrawArrays [::GL10::staticGet_GL_TRIANGLE_STRIP] 0 4
            $gl glDisableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
            $gl glDisableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
            $gl glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            $gl glPopMatrix
            return
        }
        return [next {*}$args]
    }
        
        method draw {args} {
        if {[llength $args] == 4} {
            lassign $args gl x y z
            set width [[my jget jouter] getWidth]
            set height [[my jget jouter] getHeight]
            [my jget regionRectangleFloatArray] set 7 [expr {double([[my jget displayInfoSingleton] getLastHeight])}]
            [my jget regionRectangleFloatArray] set 1 [expr {[[my jget regionRectangleFloatArray] get 7] - [expr {double($height)}]}]
            [my jget regionRectangleFloatArray] set 3 [expr {double($width)}]
            [my jget regionRectangleFloatArray] set 4 [[my jget regionRectangleFloatArray] get 1]
            [my jget regionRectangleFloatArray] set 9 [[my jget regionRectangleFloatArray] get 3]
            [my jget regionRectangleFloatArray] set 10 [[my jget regionRectangleFloatArray] get 7]
            [my jget regionTextureRectangleFloatArray] set 0 0.0
            [my jget regionTextureRectangleFloatArray] set 1 1.0
            [my jget regionTextureRectangleFloatArray] set 2 1.0
            [my jget regionTextureRectangleFloatArray] set 3 1.0
            [my jget regionTextureRectangleFloatArray] set 4 0.0
            [my jget regionTextureRectangleFloatArray] set 5 0.0
            [my jget regionTextureRectangleFloatArray] set 6 1.0
            [my jget regionTextureRectangleFloatArray] set 7 0.0
            $gl glPushMatrix
            [[my jget jouter] jget openGLESImageTranslate] translate $gl [my jget jouter] [expr {double($x)}] [expr {double([expr {-$y}])}]
            set imageProcessor [[my jget jouter] jget imageProcessor]
            $imageProcessor scale $gl [[my jget openGLESImageProperties] jget scaleX] [[my jget openGLESImageProperties] jget scaleY]
            $imageProcessor colorMask $gl [[my jget openGLESImageProperties] jget redf] [[my jget openGLESImageProperties] jget greenf] [[my jget openGLESImageProperties] jget bluef] [[my jget openGLESImageProperties] jget alphaf]
            [[my jget jouter] jget openGLESImageTranslate] translate2 $gl [my jget jouter]
            [my jget regionRectangleVertexFloatBuffer] put [my jget regionRectangleFloatArray]
            [my jget glUtil] position [my jget regionRectangleVertexFloatBuffer] 0
            $gl glVertexPointer 3 [::GL10::staticGet_GL_FLOAT] 0 [my jget regionRectangleVertexFloatBuffer]
            $gl glEnableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
            $gl glEnable [::GL10::staticGet_GL_TEXTURE_2D]
            $gl glBindTexture [::GL10::staticGet_GL_TEXTURE_2D] [[my jget openGLESImageProperties] jget textureID]
            $gl glEnableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
            [my jget glUtil] rotateUVs [my jget regionTextureRectangleFloatArray] [expr {double([expr {-[[my jget openGLESImageProperties] jget angle]}])}] 0.5 0.5
            [my jget glUtil] position [my jget textureVertexFloatBuffer] 0
            [my jget textureVertexFloatBuffer] put [my jget regionTextureRectangleFloatArray]
            [my jget glUtil] position [my jget textureVertexFloatBuffer] 0
            $gl glTexCoordPointer 2 [::GL10::staticGet_GL_FLOAT] 0 [my jget textureVertexFloatBuffer]
            $gl glDrawArrays [::GL10::staticGet_GL_TRIANGLE_STRIP] 0 4
            $gl glDisableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
            $gl glDisableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
            $gl glDisable [::GL10::staticGet_GL_TEXTURE_2D]
            $gl glPopMatrix
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1} ::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1

namespace eval ::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 {
}


