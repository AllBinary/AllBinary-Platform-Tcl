# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::LazyImageRotationAnimationFactory]} {
    oo::define ::LazyImageRotationAnimationFactory superclass ::JObject
} else {
oo::class create ::LazyImageRotationAnimationFactory {
    superclass ::JObject
}
}

oo::define ::LazyImageRotationAnimationFactory {
    method initDefaults_LazyImageRotationAnimationFactory {} {
        my variable layoutIndex animationInterfaceFactoryInterface scaleProperties
        set layoutIndex 0
        set animationInterfaceFactoryInterface {}
        set scaleProperties {}
    }
    method initFields_LazyImageRotationAnimationFactory {} {
        
        
        my jset scaleProperties [::ScaleProperties::staticGet_instance]
        return
    }
    
    constructor {layoutIndex associatedLazyAnimationId animationInterfaceFactoryInterface} {
        my initDefaults_LazyImageRotationAnimationFactory
        next
        my initFields_LazyImageRotationAnimationFactory
        my jset layoutIndex $layoutIndex
        my jset animationInterfaceFactoryInterface $animationInterfaceFactoryInterface
        [::ImageCacheFactory::getInstance] jset hasAnyLazyAnimationFactories true
        if {[expr {[[my jget animationInterfaceFactoryInterface] jget animationBehaviorFactory] == [::AnimationBehaviorFactory::getInstance]}]} {
            ::ForcedLogUtil::log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" [self]
        }
    }
    

    method getInstance {instanceId} {
        my variable animationInterfaceFactoryInterface scaleProperties
        if {[[$animationInterfaceFactoryInterface getImage] isReady]} {
            $animationInterfaceFactoryInterface setInitialScale $scaleProperties
            return [$animationInterfaceFactoryInterface getInstance $instanceId]
        } else {
            return [::LazyImageRotationAnimation new [my jget layoutIndex] $instanceId $scaleProperties $animationInterfaceFactoryInterface [[$animationInterfaceFactoryInterface jget animationBehaviorFactory] getOrCreateInstance]]
        }
    }
    

    method setInitialScale {scaleProperties} {
        my jset scaleProperties $scaleProperties
    }
}
jregisterclass {org.allbinary.animation.image.LazyImageRotationAnimationFactory} ::LazyImageRotationAnimationFactory {::AnimationInterfaceFactoryInterface}

namespace eval ::LazyImageRotationAnimationFactory {
}


