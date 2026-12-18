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

if {[info object isa class ::AllBinaryJ2SEImageRotationAnimation]} {
    oo::define ::AllBinaryJ2SEImageRotationAnimation superclass ::ImageBaseRotationAnimation
} else {
oo::class create ::AllBinaryJ2SEImageRotationAnimation {
    superclass ::ImageBaseRotationAnimation
}
}

oo::define ::AllBinaryJ2SEImageRotationAnimation {
    method initDefaults_AllBinaryJ2SEImageRotationAnimation {} {
        my variable imageRotationUtil imageModifierUtil realOriginalImage originalImageArray twoImages imageToShow bufferedImageIndex lastScaleX lastScaleY scaleX scaleY maxScaleX maxScaleY alphaProcessor setColorProcessor changeColorProcessor scaleProcessor
        set imageRotationUtil {}
        set imageModifierUtil {}
        set realOriginalImage {}
        set originalImageArray {}
        set twoImages {}
        set imageToShow {}
        set bufferedImageIndex 0
        set lastScaleX 0.0
        set lastScaleY 0.0
        set scaleX 0.0
        set scaleY 0.0
        set maxScaleX 0.0
        set maxScaleY 0.0
        set alphaProcessor {}
        set setColorProcessor {}
        set changeColorProcessor {}
        set scaleProcessor {}
    }
    method initFields_AllBinaryJ2SEImageRotationAnimation {} {
        my jset imageRotationUtil [::ImageRotationUtil::getInstance]
        my jset imageModifierUtil [::ImageModifierUtil::getInstanceOrCreate]
        
        my jset originalImageArray [jarray 1 {} {ClassOrInterfaceType}]
        my jset twoImages [jarray 2 {} {ClassOrInterfaceType}]
        
        
        my jset lastScaleX 1.0
        my jset lastScaleY 1.0
        my jset scaleX 1.0
        my jset scaleY 1.0
        
        
        my jset alphaProcessor [::ModifierBaseProcessor::getInstance]
        my jset setColorProcessor [::ModifierBaseProcessor::getInstance]
        my jset changeColorProcessor [::ModifierBaseProcessor::getInstance]
        my jset scaleProcessor [::ScaleProcessor::getInstance]
        return
    }
    
    constructor {originalImage image angleInfo totalAngle animationBehavior} {
        my initDefaults_AllBinaryJ2SEImageRotationAnimation
        next $image $angleInfo $totalAngle $animationBehavior
        my initFields_AllBinaryJ2SEImageRotationAnimation
        my jset realOriginalImage $originalImage
        [my jget originalImageArray] set 0 $originalImage
        my jset imageToShow $image
        [my jget twoImages] set 0 $image
        [my jget twoImages] set 1 [[::ImageCopyUtil::getInstance] createImageForRotation $image]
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
            my jset setColorProcessor [::SetColorProcessor::getInstance]
            my updateImage
        }
            return
        }
        return [next {*}$args]
    }
    

    method changeBasicColor {basicColor} {
        set changed false
        if {[expr {[expr {[my getChangeBasicColor] eq {}}] || [expr {[junbox [my getChangeBasicColor] intValue] != [junbox $basicColor intValue]}]}]} {
            set changed true
        }
        my [jsupermethod [self class] changeBasicColor] $basicColor
        if {$changed} {
            my jset changeColorProcessor [::ChangeColorProcessor::getInstance]
            my updateImage
        }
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
    

    method setScale {scaleX scaleY} {
        my variable lastScaleX lastScaleY
        my jset scaleX $scaleX
        my jset scaleY $scaleY
        if {[expr {[expr {[my jget scaleX] != $lastScaleX}] || [expr {[my jget scaleY] != $lastScaleY}]}]} {
            [my jget scaleProcessor] update [my jget realOriginalImage] [my jget originalImageArray] [my jget twoImages] [my jget bufferedImageIndex] [my jget scaleX] [my jget scaleY] [my jget maxScaleX] [my jget maxScaleY]
            my updateImage
        }
        my jset lastScaleX [my jget scaleX]
        my jset lastScaleY [my jget scaleY]
    }
    

    method setMaxScale {maxScaleX maxScaleY} {
        my jset maxScaleX $maxScaleX
        my jset maxScaleY $maxScaleY
        [my jget scaleProcessor] update [my jget realOriginalImage] [my jget originalImageArray] [my jget twoImages] [my jget bufferedImageIndex] [my jget scaleX] [my jget scaleY] [my jget maxScaleX] [my jget maxScaleY]
        my updateImage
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
        my variable imageModifierUtil twoImages bufferedImageIndex
        [my jget imageRotationUtil] rotateImage [[my jget originalImageArray] get 0] [$twoImages get $bufferedImageIndex] [jint [expr {[jint [[my jget angleInfo] getAngle]] + 90}]]
        [my jget alphaProcessor] updateAlpha $imageModifierUtil [::NullImage::staticGet_NULL_IMAGE] [$twoImages get $bufferedImageIndex] 0 [my jget alphaP]
        [my jget setColorProcessor] updateColor $imageModifierUtil [::NullImage::staticGet_NULL_IMAGE] [$twoImages get $bufferedImageIndex] 0 [my jget basicColor]
        [my jget changeColorProcessor] updateColor $imageModifierUtil [::NullImage::staticGet_NULL_IMAGE] [$twoImages get $bufferedImageIndex] 0 [my jget changeBasicColorP]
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
    

    method close {} {
        my variable originalImageArray twoImages
        my [jsupermethod [self class] close]
        set disposalUtil [::DisposalUtil::getInstance]
        set size2 [$twoImages length]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$twoImages get $index]
        }
        set size [$originalImageArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$originalImageArray get $index]
        }
        $disposalUtil disposeImage [my jget realOriginalImage]
        $disposalUtil disposeImage [my jget imageToShow]
    }
    

    method finalize {} {
        my variable originalImageArray twoImages
        my [jsupermethod [self class] finalize]
        set disposalUtil [::DisposalUtil::getInstance]
        set size2 [$twoImages length]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$twoImages get $index]
        }
        set size [$originalImageArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $disposalUtil disposeImage [$originalImageArray get $index]
        }
        $disposalUtil disposeImage [my jget realOriginalImage]
        $disposalUtil disposeImage [my jget imageToShow]
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation} ::AllBinaryJ2SEImageRotationAnimation

namespace eval ::AllBinaryJ2SEImageRotationAnimation {
}


