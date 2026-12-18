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
# package org.allbinary.media.image

if {[info object isa class ::ImageModifierUtil]} {
    oo::define ::ImageModifierUtil superclass ::JObject
} else {
oo::class create ::ImageModifierUtil {
    superclass ::JObject
}
}

oo::define ::ImageModifierUtil {
    method initDefaults_ImageModifierUtil {} {
        my variable paint
        set paint {}
    }
    method initFields_ImageModifierUtil {} {
        my jset paint [::Paint new [::Paint::staticGet_ANTI_ALIAS_FLAG]]
        return
    }

    constructor {} {
        my initDefaults_ImageModifierUtil
        next
        my initFields_ImageModifierUtil
    }
    
    

    method setColor {unusedOriginalImage image imageIndex basicColor} {
        [my jget paint] setColorFilter [::PorterDuffColorFilter new [junbox $basicColor intValue] [[::PorterDuff::staticGet_Mode] jget SRC_IN]]
    }
    

    method changeColor {unusedOriginalImage image imageIndex basicColor} {
        [my jget paint] setColorFilter [::PorterDuffColorFilter new [junbox $basicColor intValue] [[::PorterDuff::staticGet_Mode] jget SRC_IN]]
    }
    

    method setAlpha {originalImage image imageIndex alphaInt} {
        my variable paint
        if {[expr {$alphaInt != [$paint getAlpha]}]} {
            $paint setAlpha $alphaInt
        }
    }
    

    method getImageArray {originalImageArray} {
        return $originalImageArray
    }
    

    method handleImage {imageArray index image} {
    }
    

    method reset {} {
    }
}
jregisterclass {org.allbinary.media.image.ImageModifierUtil} ::ImageModifierUtil

namespace eval ::ImageModifierUtil {
    proc getInstanceOrCreate {} {
        return [::ImageModifierUtil new]
    }
}


