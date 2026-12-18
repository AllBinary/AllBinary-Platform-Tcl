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
# package org.allbinary.animation.image.sprite

if {[info object isa class ::ImageCaptionIndexedAnimationFactory]} {
    oo::define ::ImageCaptionIndexedAnimationFactory superclass ::JObject
} else {
oo::class create ::ImageCaptionIndexedAnimationFactory {
    superclass ::JObject
}
}

oo::define ::ImageCaptionIndexedAnimationFactory {
    method initDefaults_ImageCaptionIndexedAnimationFactory {} {
        my variable animationFactoryImageScaleUtil animationFactorySpriteScaleUtil captionImage spriteMovieImage frameWidth frameHeight captionDx captionDy dx dy time soundInterface scaleProperties animationBehaviorFactory
        set animationFactoryImageScaleUtil {}
        set animationFactorySpriteScaleUtil {}
        set captionImage {}
        set spriteMovieImage {}
        set frameWidth 0
        set frameHeight 0
        set captionDx 0
        set captionDy 0
        set dx 0
        set dy 0
        set time 0
        set soundInterface {}
        set scaleProperties {}
        set animationBehaviorFactory {}
    }
    method initFields_ImageCaptionIndexedAnimationFactory {} {
        my jset animationFactoryImageScaleUtil [::AnimationFactoryImageScaleUtil::getInstance]
        my jset animationFactorySpriteScaleUtil [::AnimationFactorySpriteScaleUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        my jset scaleProperties [::ScaleProperties::staticGet_instance]
        
        return
    }
    
    constructor {captionImage spriteMovieImage soundInterface frameWidth frameHeight captionDx captionDy dx dy time animationBehaviorFactory} {
        my initDefaults_ImageCaptionIndexedAnimationFactory
        next
        my initFields_ImageCaptionIndexedAnimationFactory
        if {[expr {$animationBehaviorFactory eq [::AnimationBehaviorFactory::getInstance]}]} {
            ::ForcedLogUtil::log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" [self]
        }
        my jset captionImage $captionImage
        my jset spriteMovieImage $spriteMovieImage
        my jset frameWidth $frameWidth
        my jset frameHeight $frameHeight
        my jset captionDx $captionDx
        my jset captionDy $captionDy
        my jset dx $dx
        my jset dy $dy
        my jset time $time
        my jset soundInterface $soundInterface
        my jset animationBehaviorFactory $animationBehaviorFactory
    }
    

    method getInstance {instanceId} {
        my variable captionImage spriteMovieImage scaleProperties animationBehaviorFactory
        set scaledImage [[my jget animationFactoryImageScaleUtil] createImage $captionImage [$captionImage getWidth] [$captionImage getHeight] [$scaleProperties jget scaleWidth] [$scaleProperties jget scaleHeight]]
        set animationInterface [::ImageAnimation new $scaledImage [$animationBehaviorFactory getOrCreateInstance]]
        set sprite [[my jget animationFactorySpriteScaleUtil] createImage $spriteMovieImage [my jget frameWidth] [my jget frameHeight] [$scaleProperties jget scaleWidth] [$scaleProperties jget scaleHeight]]
        set movieIndexedAnimationInterface [::SpriteIndexedAnimation new $sprite $spriteMovieImage [[::BasicColorUtil::getInstance] jget ZERO_ARRAY] [$animationBehaviorFactory getOrCreateInstance]]
        set player [[my jget soundInterface] getPlayerP]
        if {[expr {$player eq {}}]} {
            ::error [jexception Exception "Sound Was not Initialized"]
        }
        return [::CaptionIndexedAnimation new $animationInterface $movieIndexedAnimationInterface $player [my jget captionDx] [my jget captionDy] [my jget dx] [my jget dy] [my jget time] [$animationBehaviorFactory getOrCreateInstance]]
    }
    

    method setInitialScale {scaleProperties} {
        my jset scaleProperties $scaleProperties
    }
}
jregisterclass {org.allbinary.animation.image.sprite.ImageCaptionIndexedAnimationFactory} ::ImageCaptionIndexedAnimationFactory {::AnimationInterfaceFactoryInterface}

namespace eval ::ImageCaptionIndexedAnimationFactory {
}


