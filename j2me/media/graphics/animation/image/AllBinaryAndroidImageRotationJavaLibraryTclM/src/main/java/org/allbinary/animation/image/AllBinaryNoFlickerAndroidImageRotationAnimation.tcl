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

if {[info object isa class ::AllBinaryNoFlickerAndroidImageRotationAnimation]} {
    oo::define ::AllBinaryNoFlickerAndroidImageRotationAnimation superclass ::ImageBaseRotationAnimation
} else {
oo::class create ::AllBinaryNoFlickerAndroidImageRotationAnimation {
    superclass ::ImageBaseRotationAnimation
}
}

oo::define ::AllBinaryNoFlickerAndroidImageRotationAnimation {
    method initDefaults_AllBinaryNoFlickerAndroidImageRotationAnimation {} {
        my variable imageModifierUtil androidImageUtil matrix halfWidth halfHeight increment originalImage twoImages imageToShow bufferedImageIndex
        set imageModifierUtil {}
        set androidImageUtil {}
        set matrix {}
        set halfWidth 0
        set halfHeight 0
        set increment 0
        set originalImage {}
        set twoImages {}
        set imageToShow {}
        set bufferedImageIndex 0
    }
    method initFields_AllBinaryNoFlickerAndroidImageRotationAnimation {} {
        my jset imageModifierUtil [::ImageModifierUtil::getInstanceOrCreate]
        my jset androidImageUtil [::AndroidImageUtil::getInstance]
        my jset matrix [::Matrix new]
        
        
        
        
        my jset twoImages [jarray 2 {} {ClassOrInterfaceType}]
        
        
        return
    }
    
    constructor {originalImage image angleInfo totalAngle animationBehavior} {
        my initDefaults_AllBinaryNoFlickerAndroidImageRotationAnimation
        next $image $angleInfo $totalAngle $animationBehavior
        my initFields_AllBinaryNoFlickerAndroidImageRotationAnimation
        my jset originalImage $originalImage
        my jset halfWidth [expr {[$image getWidth] >> 1}]
        my jset halfHeight [expr {[$image getHeight] >> 1}]
        my jset increment [[[my jget angleInfo] getAngleIncrementInfo] getAngleIncrement]
        my jset imageToShow $image
        [my jget twoImages] set 0 $image
        [my jget twoImages] set 1 [[::ImageCopyUtil::getInstance] createImage $image]
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        set changed false
        if {[expr {[expr {[my getBasicColorP] eq {}}] || [expr {[junbox [my getBasicColorP] intValue] != [junbox $basicColor intValue]}]}]} {
            [my jget imageModifierUtil] setColor [my jget originalImage] [my jget imageToShow] 0 $basicColor
            set changed true
        }
        my [jsupermethod [self class] setBasicColorP] $basicColor
        if {$changed} {
            [my jget matrix] setRotate 0.0 [expr {double([my jget halfWidth])}] [expr {double([my jget halfHeight])}]
            my updateImage
        }
            return
        }
        return [next {*}$args]
    }
    

    method changeBasicColor {basicColor} {
        my setBasicColorP $basicColor
    }
    
    method setAlpha {args} {
        if {[llength $args] == 1} {
            lassign $args alpha
        set changed false
        if {[expr {[my jget alphaP] != $alpha}]} {
            set changed true
        }
        my [jsupermethod [self class] setAlpha] $alpha
        [my jget imageModifierUtil] setAlpha [my jget originalImage] [my jget imageToShow] 0 [my jget alphaP]
        if {$changed} {
            [my jget matrix] setRotate 0.0 [expr {double([my jget halfWidth])}] [expr {double([my jget halfHeight])}]
            my updateImage
        }
            return
        }
        return [next {*}$args]
    }
    

    method nextRotation {} {
        my [jsupermethod [self class] nextRotation]
        [my jget matrix] setRotate [expr {double([my jget increment])}] [expr {double([my jget halfWidth])}] [expr {double([my jget halfHeight])}]
        my updateImage
    }
    

    method previousRotation {} {
        my [jsupermethod [self class] previousRotation]
        [my jget matrix] setRotate [expr {double([expr {-[my jget increment]}])}] [expr {double([my jget halfWidth])}] [expr {double([my jget halfHeight])}]
        my updateImage
    }
    

    method updateImage {} {
        [my jget androidImageUtil] rotate [[my jget twoImages] get [my jget bufferedImageIndex]] [my jget originalImage] [my jget matrix] [[my jget imageModifierUtil] jget paint]
        my swap
    }
    

    method setFrame {index} {
        set currentFrame [[my jget circularIndexUtil] getIndex]
        [my jget circularIndexUtil] setIndex $index
        set newFrame [[my jget circularIndexUtil] getIndex]
        [my jget angleInfo] adjustAngle $newFrame
        [my jget matrix] setRotate [expr {[expr {double([jint [expr {$newFrame - $currentFrame}]])}] * [expr {double([my jget increment])}]}] [expr {double([my jget halfWidth])}] [expr {double([my jget halfHeight])}]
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
jregisterclass {org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation} ::AllBinaryNoFlickerAndroidImageRotationAnimation

namespace eval ::AllBinaryNoFlickerAndroidImageRotationAnimation {
}


