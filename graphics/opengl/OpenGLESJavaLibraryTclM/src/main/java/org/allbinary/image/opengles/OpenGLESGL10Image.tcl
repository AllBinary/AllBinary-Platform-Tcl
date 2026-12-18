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
        my variable textureVertexFloatBuffer realOpenGLESImageDraw openGLESImageDraw
        set textureVertexFloatBuffer {}
        set realOpenGLESImageDraw {}
        set openGLESImageDraw {}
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
        my variable jouter glUtil displayInfoSingleton textureVertexFloatBuffer regionTextureRectangleFloatArray regionTextureVertexFloatBuffer regionRectangleFloatArray regionRectangleVertexFloatBuffer openGLESImageProperties
        set jouter {}
        set glUtil {}
        set displayInfoSingleton {}
        set textureVertexFloatBuffer {}
        set regionTextureRectangleFloatArray {}
        set regionTextureVertexFloatBuffer {}
        set regionRectangleFloatArray {}
        set regionRectangleVertexFloatBuffer {}
        set openGLESImageProperties {}
    }
    method initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 {} {
            
            
            
            
            
            
            
            
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1
            next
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
        my variable jouter glUtil regionTextureRectangleFloatArray regionTextureVertexFloatBuffer regionRectangleFloatArray regionRectangleVertexFloatBuffer openGLESImageProperties
            set imageWidth [$jouter getWidth]
            set imageHeight [$jouter getHeight]
            $regionRectangleFloatArray set 7 [expr {double($viewHeight)}]
            $regionRectangleFloatArray set 1 [expr {[$regionRectangleFloatArray get 7] - $height}]
            $regionRectangleFloatArray set 3 $width
            $regionRectangleFloatArray set 4 [$regionRectangleFloatArray get 1]
            $regionRectangleFloatArray set 9 [$regionRectangleFloatArray get 3]
            $regionRectangleFloatArray set 10 [$regionRectangleFloatArray get 7]
            $regionTextureRectangleFloatArray set 0 [expr {$x_src / [expr {double($imageWidth)}]}]
            $regionTextureRectangleFloatArray set 1 [expr {[expr {$y_src + $height}] / [expr {double($imageHeight)}]}]
            $regionTextureRectangleFloatArray set 2 [expr {[expr {$x_src + $width}] / [expr {double($imageWidth)}]}]
            $regionTextureRectangleFloatArray set 3 [$regionTextureRectangleFloatArray get 1]
            $regionTextureRectangleFloatArray set 4 [$regionTextureRectangleFloatArray get 0]
            $regionTextureRectangleFloatArray set 5 [expr {$y_src / [expr {double($imageHeight)}]}]
            $regionTextureRectangleFloatArray set 6 [$regionTextureRectangleFloatArray get 2]
            $regionTextureRectangleFloatArray set 7 [$regionTextureRectangleFloatArray get 5]
            set u_center [expr {[expr {[$regionTextureRectangleFloatArray get 0] + [$regionTextureRectangleFloatArray get 2]}] / 2.0}]
            set v_center [expr {[expr {[$regionTextureRectangleFloatArray get 5] + [$regionTextureRectangleFloatArray get 1]}] / 2.0}]
            $glUtil rotateUVs $regionTextureRectangleFloatArray [expr {double([expr {-[$openGLESImageProperties jget angle]}])}] $u_center $v_center
            $gl glPushMatrix
            set imageProcessor [$jouter jget imageProcessor]
            [$jouter jget openGLESImageTranslate] translate $gl $jouter [expr {double($x)}] [expr {double([expr {-$y}])}]
            $imageProcessor scale $gl [$openGLESImageProperties jget scaleX] [$openGLESImageProperties jget scaleY]
            $imageProcessor colorMask $gl [$openGLESImageProperties jget redf] [$openGLESImageProperties jget greenf] [$openGLESImageProperties jget bluef] [$openGLESImageProperties jget alphaf]
            [$jouter jget openGLESImageTranslate] translate2 $gl $jouter
            $regionRectangleVertexFloatBuffer put $regionRectangleFloatArray
            $glUtil position $regionRectangleVertexFloatBuffer 0
            $gl glVertexPointer 3 [::GL10::staticGet_GL_FLOAT] 0 $regionRectangleVertexFloatBuffer
            $gl glEnableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
            $gl glEnable [::GL10::staticGet_GL_TEXTURE_2D]
            $gl glBindTexture [::GL10::staticGet_GL_TEXTURE_2D] [$openGLESImageProperties jget textureID]
            $gl glEnableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
            $regionTextureVertexFloatBuffer put $regionTextureRectangleFloatArray
            $glUtil position $regionTextureVertexFloatBuffer 0
            $gl glTexCoordPointer 2 [::GL10::staticGet_GL_FLOAT] 0 $regionTextureVertexFloatBuffer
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
        my variable jouter glUtil textureVertexFloatBuffer regionTextureRectangleFloatArray regionRectangleFloatArray regionRectangleVertexFloatBuffer openGLESImageProperties
            set width [$jouter getWidth]
            set height [$jouter getHeight]
            $regionRectangleFloatArray set 7 [expr {double([[my jget displayInfoSingleton] getLastHeight])}]
            $regionRectangleFloatArray set 1 [expr {[$regionRectangleFloatArray get 7] - [expr {double($height)}]}]
            $regionRectangleFloatArray set 3 [expr {double($width)}]
            $regionRectangleFloatArray set 4 [$regionRectangleFloatArray get 1]
            $regionRectangleFloatArray set 9 [$regionRectangleFloatArray get 3]
            $regionRectangleFloatArray set 10 [$regionRectangleFloatArray get 7]
            $regionTextureRectangleFloatArray set 0 0.0
            $regionTextureRectangleFloatArray set 1 1.0
            $regionTextureRectangleFloatArray set 2 1.0
            $regionTextureRectangleFloatArray set 3 1.0
            $regionTextureRectangleFloatArray set 4 0.0
            $regionTextureRectangleFloatArray set 5 0.0
            $regionTextureRectangleFloatArray set 6 1.0
            $regionTextureRectangleFloatArray set 7 0.0
            $gl glPushMatrix
            [$jouter jget openGLESImageTranslate] translate $gl $jouter [expr {double($x)}] [expr {double([expr {-$y}])}]
            set imageProcessor [$jouter jget imageProcessor]
            $imageProcessor scale $gl [$openGLESImageProperties jget scaleX] [$openGLESImageProperties jget scaleY]
            $imageProcessor colorMask $gl [$openGLESImageProperties jget redf] [$openGLESImageProperties jget greenf] [$openGLESImageProperties jget bluef] [$openGLESImageProperties jget alphaf]
            [$jouter jget openGLESImageTranslate] translate2 $gl $jouter
            $regionRectangleVertexFloatBuffer put $regionRectangleFloatArray
            $glUtil position $regionRectangleVertexFloatBuffer 0
            $gl glVertexPointer 3 [::GL10::staticGet_GL_FLOAT] 0 $regionRectangleVertexFloatBuffer
            $gl glEnableClientState [::GL10::staticGet_GL_VERTEX_ARRAY]
            $gl glEnable [::GL10::staticGet_GL_TEXTURE_2D]
            $gl glBindTexture [::GL10::staticGet_GL_TEXTURE_2D] [$openGLESImageProperties jget textureID]
            $gl glEnableClientState [::GL10::staticGet_GL_TEXTURE_COORD_ARRAY]
            $glUtil rotateUVs $regionTextureRectangleFloatArray [expr {double([expr {-[$openGLESImageProperties jget angle]}])}] 0.5 0.5
            $glUtil position $textureVertexFloatBuffer 0
            $textureVertexFloatBuffer put $regionTextureRectangleFloatArray
            $glUtil position $textureVertexFloatBuffer 0
            $gl glTexCoordPointer 2 [::GL10::staticGet_GL_FLOAT] 0 $textureVertexFloatBuffer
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


