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

if {[info object isa class ::AllBinaryHTMLImageRotationAnimationFactory]} {
    oo::define ::AllBinaryHTMLImageRotationAnimationFactory superclass ::BaseImageAnimationFactory
} else {
oo::class create ::AllBinaryHTMLImageRotationAnimationFactory {
    superclass ::BaseImageAnimationFactory
}
}

oo::define ::AllBinaryHTMLImageRotationAnimationFactory {
    method initDefaults_AllBinaryHTMLImageRotationAnimationFactory {} {
        my variable angleIncrement
        set angleIncrement 0
    }
    method initFields_AllBinaryHTMLImageRotationAnimationFactory {} {
        
        return
    }
    
    
    constructor {image width height angleIncrement animationBehaviorFactory} {
        my initDefaults_AllBinaryHTMLImageRotationAnimationFactory
        next $image [::PrimitiveIntUtil::getArrayInstance] $width $height 0 0 $animationBehaviorFactory
        my jset angleIncrement $angleIncrement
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
    

    method getInstance {instanceId} {
        set scaledImage [[my jget animationFactoryImageScaleUtil] createImage [my getImage] [[my jget animationFactoryInitializationVisitor] jget width] [[my jget animationFactoryInitializationVisitor] jget height] [[my jget scaleProperties] jget scaleWidth] [[my jget scaleProperties] jget scaleHeight]]
        set copyOfScaledImage [[::ImageCopyUtil::getInstance] createImage $scaledImage]
        if {[expr {[expr {[[my jget animationFactoryInitializationVisitor] jget dx] != 0}] || [expr {[[my jget animationFactoryInitializationVisitor] jget dy] != 0}]}]} {
            [my jget animationFactoryImageScaleUtil] processAdjust [self]
            return [::AllBinaryAdjustedHTMLImageRotationAnimation new $scaledImage $copyOfScaledImage [::AngleInfo::getInstance [my getAngleIncrement]] [[::AngleFactory::getInstance] jget TOTAL_ANGLE] [[my jget animationFactoryInitializationVisitor] jget dx] [[my jget animationFactoryInitializationVisitor] jget dy] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        } else {
            return [::AllBinaryHTMLImageRotationAnimation new $scaledImage $copyOfScaledImage [::AngleInfo::getInstance [my jget angleIncrement]] [[::AngleFactory::getInstance] jget TOTAL_ANGLE] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        }
    }
    

    method getAngleIncrement {} {
        return [my jget angleIncrement]
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimationFactory} ::AllBinaryHTMLImageRotationAnimationFactory

namespace eval ::AllBinaryHTMLImageRotationAnimationFactory {
    proc createFactoryADXY {image width height dx dy angleIncrement animationBehaviorFactory} {
        set htmlImageRotationAnimationFactory [::AllBinaryHTMLImageRotationAnimationFactory new $image $width $height $angleIncrement $animationBehaviorFactory]
        $htmlImageRotationAnimationFactory init $dx $dy
        return $htmlImageRotationAnimationFactory
    }
}


