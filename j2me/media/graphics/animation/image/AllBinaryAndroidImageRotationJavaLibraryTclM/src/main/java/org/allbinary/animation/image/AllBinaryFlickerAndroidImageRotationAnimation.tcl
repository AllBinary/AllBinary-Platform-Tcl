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

if {[info object isa class ::AllBinaryFlickerAndroidImageRotationAnimation]} {
    oo::define ::AllBinaryFlickerAndroidImageRotationAnimation superclass ::ImageBaseRotationAnimation
} else {
oo::class create ::AllBinaryFlickerAndroidImageRotationAnimation {
    superclass ::ImageBaseRotationAnimation
}
}

oo::define ::AllBinaryFlickerAndroidImageRotationAnimation {
    method initDefaults_AllBinaryFlickerAndroidImageRotationAnimation {} {
        my variable imageModifierUtil androidImageUtil matrix halfWidth halfHeight increment originalImage
        set imageModifierUtil {}
        set androidImageUtil {}
        set matrix {}
        set halfWidth 0
        set halfHeight 0
        set increment 0
        set originalImage {}
    }
    method initFields_AllBinaryFlickerAndroidImageRotationAnimation {} {
        my jset imageModifierUtil [::ImageModifierUtil::getInstanceOrCreate]
        my jset androidImageUtil [::AndroidImageUtil::getInstance]
        my jset matrix [::Matrix new]
        
        
        
        
        return
    }
    
    constructor {originalImage image angleInfo totalAngle animationBehavior} {
        my initDefaults_AllBinaryFlickerAndroidImageRotationAnimation
        next $image $angleInfo $totalAngle $animationBehavior
        my initFields_AllBinaryFlickerAndroidImageRotationAnimation
        my jset originalImage $originalImage
        my jset halfWidth [expr {[$image getWidth] >> 1}]
        my jset halfHeight [expr {[$image getHeight] >> 1}]
        my jset increment [[[my jget angleInfo] getAngleIncrementInfo] getAngleIncrement]
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        set changed false
        if {[expr {[expr {[my getBasicColorP] eq {}}] || [expr {[junbox [my getBasicColorP] intValue] != [junbox $basicColor intValue]}]}]} {
            [my jget imageModifierUtil] setColor [my jget originalImage] [my getImage] 0 $basicColor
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
        [my jget imageModifierUtil] setAlpha [my jget originalImage] [my getImage] 0 [my jget alphaP]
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
        [my jget androidImageUtil] rotate [my getImage] [my jget originalImage] [my jget matrix] [[my jget imageModifierUtil] jget paint]
    }
    

    method setFrame {index} {
        set currentFrame [[my jget circularIndexUtil] getIndex]
        [my jget circularIndexUtil] setIndex $index
        set newFrame [[my jget circularIndexUtil] getIndex]
        [my jget angleInfo] adjustAngle $newFrame
        [my jget matrix] setRotate [expr {[expr {double([jint [expr {$newFrame - $currentFrame}]])}] * [expr {double([my jget increment])}]}] [expr {double([my jget halfWidth])}] [expr {double([my jget halfHeight])}]
        my updateImage
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation} ::AllBinaryFlickerAndroidImageRotationAnimation

namespace eval ::AllBinaryFlickerAndroidImageRotationAnimation {
}


