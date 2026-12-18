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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseImageAnimationFactory}

if {[info object isa class ::AllBinaryJ2SEImageRotationAnimationFactory]} {
    oo::define ::AllBinaryJ2SEImageRotationAnimationFactory superclass ::BaseImageAnimationFactory
} else {
oo::class create ::AllBinaryJ2SEImageRotationAnimationFactory {
    superclass ::BaseImageAnimationFactory
}
}

oo::define ::AllBinaryJ2SEImageRotationAnimationFactory {
    method initDefaults_AllBinaryJ2SEImageRotationAnimationFactory {} {
        my variable angleIncrementP resizeCanvasForRotation
        set angleIncrementP 0
        set resizeCanvasForRotation false
    }
    method initFields_AllBinaryJ2SEImageRotationAnimationFactory {} {
        
        
        return
    }
    
    
    constructor {image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation} {
        my initDefaults_AllBinaryJ2SEImageRotationAnimationFactory
        next $image [::PrimitiveIntUtil::getArrayInstance] $width $height 0 0 $animationBehaviorFactory
        my jset angleIncrementP $angleIncrement
        my jset resizeCanvasForRotation $resizeCanvasForRotation
    }
    

    method getCanvasImage {} {
        set features [::Features::getInstance]
        if {[expr {[my jget resizeCanvasForRotation] && [expr {![$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]}]}]} {
            return [[::ImageCopyUtil::getInstance] createImageScale [my getImage] 1.44 false]
        } else {
            return [my getImage]
        }
    }
    

    method getInstance {instanceId} {
        my variable angleIncrementP
        set imageCopyUtil [::ImageCopyUtil::getInstance]
        set canvasImage [my getCanvasImage]
        set scaledImage [[my jget animationFactoryImageScaleUtil] createImage $canvasImage [[my jget animationFactoryInitializationVisitor] jget width] [[my jget animationFactoryInitializationVisitor] jget height] [[my jget scaleProperties] jget scaleWidth] [[my jget scaleProperties] jget scaleHeight]]
        set openGLUtil [::OpenGLUtil::getInstance]
        set scaledImage [$openGLUtil addImage $scaledImage]
        set copyOfScaledImage [$imageCopyUtil createImageForRotation $scaledImage]
        if {[expr {[expr {[[my jget animationFactoryInitializationVisitor] jget dx] != 0}] || [expr {[[my jget animationFactoryInitializationVisitor] jget dy] != 0}]}]} {
            [my jget animationFactoryImageScaleUtil] processAdjust [self]
            return [::AllBinaryAdjustedJ2SEImageRotationAnimation new $scaledImage $copyOfScaledImage [::AngleInfo::getInstance $angleIncrementP] [[::AngleFactory::getInstance] jget TOTAL_ANGLE] [[my jget animationFactoryInitializationVisitor] jget dx] [[my jget animationFactoryInitializationVisitor] jget dy] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        } else {
            return [::AllBinaryJ2SEImageRotationAnimation new $scaledImage $copyOfScaledImage [::AngleInfo::getInstance $angleIncrementP] [[::AngleFactory::getInstance] jget TOTAL_ANGLE] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        }
    }
    

    method getAngleIncrement {} {
        return [my jget angleIncrementP]
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory} ::AllBinaryJ2SEImageRotationAnimationFactory

namespace eval ::AllBinaryJ2SEImageRotationAnimationFactory {
    proc createDXY {image width height dx dy angleIncrement animationBehaviorFactory resizeCanvasForRotation} {
        set imageRotationAnimationFactory [::AllBinaryJ2SEImageRotationAnimationFactory new $image $width $height $angleIncrement $animationBehaviorFactory $resizeCanvasForRotation]
        [$imageRotationAnimationFactory jget animationFactoryInitializationVisitor] jset dx $dx
        [$imageRotationAnimationFactory jget animationFactoryInitializationVisitor] jset dy $dy
        [$imageRotationAnimationFactory jget animationFactoryInitializationVisitor] jset originalDx $dx
        [$imageRotationAnimationFactory jget animationFactoryInitializationVisitor] jset originalDy $dy
        return $imageRotationAnimationFactory
    }
}


