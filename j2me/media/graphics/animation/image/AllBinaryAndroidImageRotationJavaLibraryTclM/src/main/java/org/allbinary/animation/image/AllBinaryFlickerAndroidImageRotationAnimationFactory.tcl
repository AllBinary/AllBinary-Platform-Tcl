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

if {[info object isa class ::AllBinaryFlickerAndroidImageRotationAnimationFactory]} {
    oo::define ::AllBinaryFlickerAndroidImageRotationAnimationFactory superclass ::JObject
} else {
oo::class create ::AllBinaryFlickerAndroidImageRotationAnimationFactory {
    superclass ::JObject
}
}

oo::define ::AllBinaryFlickerAndroidImageRotationAnimationFactory {
    method initDefaults_AllBinaryFlickerAndroidImageRotationAnimationFactory {} {
        my variable image angleIncrement animationBehaviorFactory
        set image {}
        set angleIncrement 0
        set animationBehaviorFactory {}
    }
    method initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory {} {
        my jset image [::NullImage::staticGet_NULL_IMAGE]
        
        
        return
    }
    
    constructor {image width height angleIncrement animationBehaviorFactory} {
        my initDefaults_AllBinaryFlickerAndroidImageRotationAnimationFactory
        next
        my initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory
        my setImage $image
        my jset angleIncrement $angleIncrement
        my jset animationBehaviorFactory $animationBehaviorFactory
    }
    

    method getInstance {instanceId} {
        set image [[::ImageCopyUtil::getInstance] createImage [my getImage]]
        return [::AllBinaryFlickerAndroidImageRotationAnimation new [my getImage] $image [::AngleInfo::getInstance [my jget angleIncrement]] [[::AngleFactory::getInstance] jget TOTAL_ANGLE] [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
    

    method getAngleIncrement {} {
        return [my jget angleIncrement]
    }
    

    method setImage {image} {
        my jset image $image
    }
    

    method getImage {} {
        return [my jget image]
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory} ::AllBinaryFlickerAndroidImageRotationAnimationFactory {::AnimationInterfaceFactoryInterface}

namespace eval ::AllBinaryFlickerAndroidImageRotationAnimationFactory {
}


