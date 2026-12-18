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

if {[info object isa class ::AllBinaryAndroidImageRotationAnimationFactory]} {
    oo::define ::AllBinaryAndroidImageRotationAnimationFactory superclass ::BaseImageAnimationFactory
} else {
oo::class create ::AllBinaryAndroidImageRotationAnimationFactory {
    superclass ::BaseImageAnimationFactory
}
}

oo::define ::AllBinaryAndroidImageRotationAnimationFactory {
    method initDefaults_AllBinaryAndroidImageRotationAnimationFactory {} {
        my variable angleIncrement resizeCanvasForRotation
        set angleIncrement 0
        set resizeCanvasForRotation false
    }
    method initFields_AllBinaryAndroidImageRotationAnimationFactory {} {
        
        
        return
    }
    
    
    
    
    
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args dx dy
        [my jget animationFactoryInitializationVisitor] jset dx $dx
        [my jget animationFactoryInitializationVisitor] jset dy $dy
        [my jget animationFactoryInitializationVisitor] jset originalDx $dx
        [my jget animationFactoryInitializationVisitor] jset originalDy $dy
            return
        }
        return [next {*}$args]
    }
    
    constructor {image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation} {
        my initDefaults_AllBinaryAndroidImageRotationAnimationFactory
        next $image [::PrimitiveIntUtil::getArrayInstance] $width $height 0 0 $animationBehaviorFactory
        my jset angleIncrement $angleIncrement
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
        my variable angleIncrement
        set canvasImage [my getCanvasImage]
        set scaledImage [[my jget animationFactoryImageScaleUtil] createImage $canvasImage [[my jget animationFactoryInitializationVisitor] jget width] [[my jget animationFactoryInitializationVisitor] jget height] [[my jget scaleProperties] jget scaleWidth] [[my jget scaleProperties] jget scaleHeight]]
        set copyOfScaledImage [[::ImageCopyUtil::getInstance] createImage $scaledImage]
        if {[expr {[expr {[[my jget animationFactoryInitializationVisitor] jget dx] != 0}] || [expr {[[my jget animationFactoryInitializationVisitor] jget dy] != 0}]}]} {
            [my jget animationFactoryImageScaleUtil] processAdjust [self]
            return [::AllBinaryAdjustedAndroidImageRotationAnimation new $scaledImage $copyOfScaledImage [::AngleInfo::getInstance $angleIncrement] [[::AngleFactory::getInstance] jget TOTAL_ANGLE] [[my jget animationFactoryInitializationVisitor] jget dx] [[my jget animationFactoryInitializationVisitor] jget dy] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        } else {
            return [::AllBinaryFlickerAndroidImageRotationAnimation new $scaledImage $copyOfScaledImage [::AngleInfo::getInstance $angleIncrement] [[::AngleFactory::getInstance] jget TOTAL_ANGLE] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        }
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory} ::AllBinaryAndroidImageRotationAnimationFactory

namespace eval ::AllBinaryAndroidImageRotationAnimationFactory {
    proc createFactory {image width height animationBehaviorFactory} {
        return [::AllBinaryAndroidImageRotationAnimationFactory new $image $width $height [jshort [jdiv [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]] [[::GameConfigurationCentral::getInstance] getGameControlFidelity]]] $animationBehaviorFactory false]
    }
    proc createFactoryA {image width height angleIncrement animationBehaviorFactory} {
        return [::AllBinaryAndroidImageRotationAnimationFactory new $image $width $height $angleIncrement $animationBehaviorFactory false]
    }
    proc createFactoryU {image animationBehaviorFactory} {
        set androidImageRotationAnimationFactory [::AllBinaryAndroidImageRotationAnimationFactory new $image [$image getWidth] [$image getHeight] [jshort [jdiv [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]] [[::GameConfigurationCentral::getInstance] getGameControlFidelity]]] $animationBehaviorFactory false]
        $androidImageRotationAnimationFactory init [expr {-[expr {[$image getWidth] >> 2}]}] [expr {-[expr {[$image getHeight] >> 2}]}]
        return $androidImageRotationAnimationFactory
    }
    proc createFactoryDXYU {image dx dy animationBehaviorFactory} {
        set androidImageRotationAnimationFactory [::AllBinaryAndroidImageRotationAnimationFactory new $image [$image getWidth] [$image getHeight] [jshort [jdiv [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]] [[::GameConfigurationCentral::getInstance] getGameControlFidelity]]] $animationBehaviorFactory false]
        $androidImageRotationAnimationFactory init $dx $dy
        return $androidImageRotationAnimationFactory
    }
    proc createFactoryADXY {image width height dx dy angleIncrement animationBehaviorFactory resizeCanvasForRotation} {
        set androidImageRotationAnimationFactory [::AllBinaryAndroidImageRotationAnimationFactory new $image $width $height $angleIncrement $animationBehaviorFactory $resizeCanvasForRotation]
        $androidImageRotationAnimationFactory init $dx $dy
        return $androidImageRotationAnimationFactory
    }
}


