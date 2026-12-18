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
# package org.allbinary.game.resource

if {[info object isa class ::FeaturedResourceFactory]} {
    oo::define ::FeaturedResourceFactory superclass ::JObject
} else {
oo::class create ::FeaturedResourceFactory {
    superclass ::JObject
}
}

oo::define ::FeaturedResourceFactory {
    method initDefaults_FeaturedResourceFactory {} {
        my variable logUtil list commonStrings ANIMATION_FEATURES IMAGE_LABEL IMAGE_GRAPHICS_ARRAY IMAGE_GRAPHICS_ROTATION SPRITE_QUARTER SPRITE_FULL IS_LOADING_LEVEL_LABEL IS_FEATURE GAME_FEATURE_CONTROLLED
        set logUtil {}
        set list {}
        set commonStrings {}
        set ANIMATION_FEATURES {}
        set IMAGE_LABEL {}
        set IMAGE_GRAPHICS_ARRAY {}
        set IMAGE_GRAPHICS_ROTATION {}
        set SPRITE_QUARTER {}
        set SPRITE_FULL {}
        set IS_LOADING_LEVEL_LABEL {}
        set IS_FEATURE {}
        set GAME_FEATURE_CONTROLLED {}
    }
    method initFields_FeaturedResourceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset list [::BasicArrayListD new]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset ANIMATION_FEATURES "Animation Features: Vector: "
        my jset IMAGE_LABEL " Image: "
        my jset IMAGE_GRAPHICS_ARRAY "Image Array: "
        my jset IMAGE_GRAPHICS_ROTATION "Image Rotate: "
        my jset SPRITE_QUARTER " Sprite Quarter: "
        my jset SPRITE_FULL " Sprite Full: "
        my jset IS_LOADING_LEVEL_LABEL " isLoadingLevel "
        my jset IS_FEATURE " isFeature: "
        my jset GAME_FEATURE_CONTROLLED "GameFeatureControlledInterface: "
        return
    }
    
    constructor {} {
        my initDefaults_FeaturedResourceFactory
        next
        my initFields_FeaturedResourceFactory
    }
    

    method init {level} {
        my variable logUtil list commonStrings
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set featureInterface [[$list jget objectArray] get $index]
            set isLoadingLevel [$featureInterface isLoadingLevel $level]
            set isFeature [$featureInterface isFeature]
            $logUtil putF [jstr [[[[[[[[[::StringMaker new] append [my jget GAME_FEATURE_CONTROLLED]] append [jstr $featureInterface]] append [my jget IS_LOADING_LEVEL_LABEL]] append [[::ResourceLoadingLevelFactory::getInstance] getLevelString $level]] append [[::CommonSeps::getInstance] jget COLON_SEP]] appendboolean $isLoadingLevel] append [my jget IS_FEATURE]] appendboolean $isFeature]] [self] [$commonStrings jget INIT]
            if {[expr {$isLoadingLevel && $isFeature}]} {
                $featureInterface init $level
            }
        }
        set features [::Features::getInstance]
        set graphicsFeatureFactory [::GraphicsFeatureFactory::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget ANIMATION_FEATURES]
        $stringBuffer appendboolean [$features isFeature [$graphicsFeatureFactory jget VECTOR_GRAPHICS]]
        $stringBuffer append [my jget IMAGE_LABEL]
        $stringBuffer appendboolean [$features isFeature [$graphicsFeatureFactory jget IMAGE_GRAPHICS]]
        $logUtil putF [jstr $stringBuffer] [self] [$commonStrings jget INIT]
        if {[$features isFeature [$graphicsFeatureFactory jget IMAGE_GRAPHICS]]} {
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append [my jget IMAGE_GRAPHICS_ARRAY]
            $stringBuffer appendboolean [$features isFeature [$graphicsFeatureFactory jget IMAGE_TO_ARRAY_GRAPHICS]]
            $stringBuffer append [my jget IMAGE_GRAPHICS_ROTATION]
            $stringBuffer appendboolean [$features isFeature [$graphicsFeatureFactory jget IMAGE_TO_ARRAY_GRAPHICS]]
            $stringBuffer append [my jget SPRITE_QUARTER]
            $stringBuffer appendboolean [$features isFeature [$graphicsFeatureFactory jget SPRITE_QUARTER_ROTATION_GRAPHICS]]
            $stringBuffer append [my jget SPRITE_FULL]
            $stringBuffer appendboolean [$features isFeature [$graphicsFeatureFactory jget SPRITE_FULL_GRAPHICS]]
            $logUtil putF [jstr $stringBuffer] [self] [$commonStrings jget INIT]
        }
    }
    

    method clear {} {
        [my jget list] clear
    }
    

    method add {featureInterface} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [[::CommonLabels::getInstance] jget START_LABEL]] append [[::StringUtil::getInstance] toString1 $featureInterface]]] [self] [[my jget commonStrings] jget ADD]
        [my jget list] add $featureInterface
    }
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.game.resource.FeaturedResourceFactory} ::FeaturedResourceFactory

namespace eval ::FeaturedResourceFactory {
}


