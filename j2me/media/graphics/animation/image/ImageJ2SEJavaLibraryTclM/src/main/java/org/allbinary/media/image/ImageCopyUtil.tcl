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
# package org.allbinary.media.image

if {[info object isa class ::ImageCopyUtil]} {
    oo::define ::ImageCopyUtil superclass ::JObject
} else {
oo::class create ::ImageCopyUtil {
    superclass ::JObject
}
}

oo::define ::ImageCopyUtil {
    method initDefaults_ImageCopyUtil {} {
        my variable logUtil imageUtil imageCreationUtil anchor
        set logUtil {}
        set imageUtil {}
        set imageCreationUtil {}
        set anchor 0
    }
    method initFields_ImageCopyUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset imageUtil [::ImageUtil::getInstance]
        my jset imageCreationUtil [::ImageCreationUtil::getInstance]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageCopyUtil
        next
        my initFields_ImageCopyUtil
    }
    

    method createImageForRotation {originalImage} {
        return [my createImage $originalImage]
    }
    

    method createImage {originalImage} {
        set image [[my jget imageCreationUtil] createImageWH [$originalImage getWidth] [$originalImage getHeight]]
        if {[$image isMutable]} {
            [$image getGraphics] drawImage $originalImage 0 0 [my jget anchor]
            return $image
        } else {
            ::error [jexception Exception "Not Mutable"]
        }
    }
    

    method createImageScale {originalImage canvasScale resize} {
        my variable imageUtil
        set newWidth [jint [jd2i [expr {[expr {double([$originalImage getWidth])}] * $canvasScale}]]]
        set newHeight [jint [jd2i [expr {[expr {double([$originalImage getHeight])}] * $canvasScale}]]]
        if {$resize} {
            if {[expr {$newWidth < $newHeight}]} {
                set newWidth $newHeight
            }
            if {[expr {$newHeight < $newWidth}]} {
                set newHeight $newWidth
            }
        }
        set originalBufferedImage [$imageUtil getBufferedImage $originalImage]
        set bufferedImage [$imageUtil createBufferedImageWithLargerCanvas $originalBufferedImage $newWidth $newHeight]
        set image [::J2SEImmutableImage new $bufferedImage]
        return $image
    }
}
jregisterclass {org.allbinary.media.image.ImageCopyUtil} ::ImageCopyUtil

namespace eval ::ImageCopyUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageCopyUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ImageCopyUtil::staticGet_instance]
    }
}


