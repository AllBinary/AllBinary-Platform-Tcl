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
# package org.allbinary.animation.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageBaseRotationAnimation}

if {[info object isa class ::AllBinaryHTMLImageRotationAnimation]} {
    oo::define ::AllBinaryHTMLImageRotationAnimation superclass ::ImageBaseRotationAnimation
} else {
oo::class create ::AllBinaryHTMLImageRotationAnimation {
    superclass ::ImageBaseRotationAnimation
}
}

oo::define ::AllBinaryHTMLImageRotationAnimation {
    method initDefaults_AllBinaryHTMLImageRotationAnimation {} {
        my variable imageRotationUtil imageModifierUtil originalImage twoImages canvasSurfaceArray imageToShow bufferedImageIndex alphaProcessor
        set imageRotationUtil {}
        set imageModifierUtil {}
        set originalImage {}
        set twoImages {}
        set canvasSurfaceArray {}
        set imageToShow {}
        set bufferedImageIndex 0
        set alphaProcessor {}
    }
    method initFields_AllBinaryHTMLImageRotationAnimation {} {
        my jset imageRotationUtil [::ImageRotationUtil::getInstance]
        my jset imageModifierUtil [::ImageModifierUtil::getInstanceOrCreate]
        
        my jset twoImages [jarray 2 {} {ClassOrInterfaceType}]
        my jset canvasSurfaceArray [jarray 2 {} {ClassOrInterfaceType}]
        
        
        my jset alphaProcessor [::AlphaBaseProcessor::getInstance]
        return
    }
    
    constructor {originalImage image angleInfo totalAngle animationBehavior} {
        my initDefaults_AllBinaryHTMLImageRotationAnimation
        next $image $angleInfo $totalAngle $animationBehavior
        my initFields_AllBinaryHTMLImageRotationAnimation
        my jset originalImage $originalImage
        my jset imageToShow $image
        [my jget twoImages] set 0 $image
        [my jget twoImages] set 1 [[::ImageCopyUtil::getInstance] createImage $image]
        [my jget canvasSurfaceArray] set 0 [my getCanvasSurface [[my jget twoImages] get 0]]
        [my jget canvasSurfaceArray] set 1 [my getCanvasSurface [[my jget twoImages] get 1]]
    }
    

    method getCanvasSurface {image} {
        my variable originalImage
        set htmlImage $image
        set canvasImage [$htmlImage getImage]
        set playN [::PlayN::getInstance]
        set htmlGraphics [$playN graphics]
        set canvas [$htmlGraphics get $canvasImage]
        $canvas translate [jdiv [$originalImage getWidth] 2] [jdiv [$originalImage getHeight] 2]
        return $canvas
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        set changed false
        if {[expr {[expr {[my getBasicColorP] eq {}}] || [expr {[junbox [my getBasicColorP] intValue] != [junbox $basicColor intValue]}]}]} {
            set changed true
        }
        my [jsupermethod [self class] setBasicColorP] $basicColor
        if {$changed} {
            my updateImage
        }
            return
        }
        return [next {*}$args]
    }
    
    method setAlpha {args} {
        if {[llength $args] == 1} {
            lassign $args alpha
        set changed false
        if {[expr {[my jget alphaP] != $alpha}]} {
            set changed true
        }
        my [jsupermethod [self class] setAlpha] $alpha
        if {$changed} {
            my jset alphaProcessor [::AlphaProcessor::getInstance]
            my updateImage
        }
            return
        }
        return [next {*}$args]
    }
    

    method nextRotation {} {
        my [jsupermethod [self class] nextRotation]
        my updateImage
    }
    

    method previousRotation {} {
        my [jsupermethod [self class] previousRotation]
        my updateImage
    }
    

    method updateImage {} {
        my variable imageRotationUtil originalImage twoImages bufferedImageIndex
        set canvasSurface [[my jget canvasSurfaceArray] get $bufferedImageIndex]
        $canvasSurface save
        $imageRotationUtil rotateImageCanvasSurfaceClear $originalImage [$twoImages get $bufferedImageIndex] $canvasSurface [jint [expr {[jint [[my jget angleInfo] getAngle]] + 90}]]
        [my jget alphaProcessor] setAlpha [my jget imageModifierUtil] $originalImage [$twoImages get $bufferedImageIndex] [my jget alphaP]
        $imageRotationUtil drawImage $originalImage [my jget imageToShow] $canvasSurface
        $canvasSurface restore
        my swap
    }
    

    method setFrame {index} {
        my [jsupermethod [self class] setFrame] $index
        my updateImage
    }
    

    method swap {} {
        my variable bufferedImageIndex
        my jset imageToShow [[my jget twoImages] get $bufferedImageIndex]
        if {[expr {$bufferedImageIndex == 0}]} {
            my jset bufferedImageIndex 1
        } else {
            my jset bufferedImageIndex 0
        }
    }
    

    method paintXY {graphics x y} {
        $graphics drawImage [my jget imageToShow] $x $y [my jget anchor]
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation} ::AllBinaryHTMLImageRotationAnimation

namespace eval ::AllBinaryHTMLImageRotationAnimation {
}


