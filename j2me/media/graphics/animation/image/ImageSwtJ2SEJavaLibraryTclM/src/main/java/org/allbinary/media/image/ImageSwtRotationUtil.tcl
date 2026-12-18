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

if {[info object isa class ::ImageSwtRotationUtil]} {
    oo::define ::ImageSwtRotationUtil superclass ::JObject
} else {
oo::class create ::ImageSwtRotationUtil {
    superclass ::JObject
}
}

oo::define ::ImageSwtRotationUtil {
    method initDefaults_ImageSwtRotationUtil {} {
        my variable logUtil commonStrings imageUtil gameFeatureFactory features NO_COPY
        set logUtil {}
        set commonStrings {}
        set imageUtil {}
        set gameFeatureFactory {}
        set features {}
        set NO_COPY {}
    }
    method initFields_ImageSwtRotationUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageUtil [::ImageUtil::getInstance]
        my jset gameFeatureFactory [::GameFeatureFactory::getInstance]
        my jset features [::Features::getInstance]
        my jset NO_COPY "SWT should not copy images after initial loading as the alpha is not honored"
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageSwtRotationUtil
        next
        my initFields_ImageSwtRotationUtil
    }
    

    method getRotatedImage {bufferedImage totalAngle} {
        if {[expr {![[my jget features] isFeature [[my jget gameFeatureFactory] jget POST_IMAGE_LOADING_MODIFICATION]]}]} {
            [my jget logUtil] putF [my jget NO_COPY] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            return $bufferedImage
        }
        return $bufferedImage
    }
    

    method getRotatedImage2 {bufferedImage newBufferedImage gc angle} {
        if {[expr {![[my jget features] isFeature [[my jget gameFeatureFactory] jget POST_IMAGE_LOADING_MODIFICATION]]}]} {
            [my jget logUtil] putF [my jget NO_COPY] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            return $bufferedImage
        }
        return $bufferedImage
    }
    

    method rotateImage {originalSwtImage newSwtImage gc totalAngle} {
        return [my getRotatedImage2 $originalSwtImage $newSwtImage $gc $totalAngle]
    }
    

    method getRotatedImageSWT {bufferedImage newSwtImage gc totalAngle} {
        return [my getRotatedImage2 $bufferedImage $newSwtImage $gc $totalAngle]
    }
    

    method getRotatedImages {bufferedImage numberOfFrames totalAngle} {
        set bufferedImageArray [jarray $numberOfFrames {} {ClassOrInterfaceType}]
        set angle 0
        set size [$bufferedImageArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set angle [jint [expr {[jdiv $totalAngle $size] * $index}]]
            $bufferedImageArray set $index [my getRotatedImage $bufferedImage $angle]
        }
        return $bufferedImageArray
    }
    

    method createSpriteImage {bufferedImageArray} {
        set columns 9
        set rows 0
        set size [$bufferedImageArray length]
        if {[expr {$size < $columns}]} {
            set columns $size
        }
        set rows [jdiv $size $columns]
        if {[expr {[jrem $size $columns] != 0}]} {
            jpostincr rows 1
        }
        set firstBufferedImage [$bufferedImageArray get 0]
        set imageData [$firstBufferedImage getImageData]
        set bufferedImage [[my jget imageUtil] create [jint [expr {[$imageData jget width] * $columns}]] [jint [expr {[$imageData jget height] * $rows}]]]
        set gc [::GC new $bufferedImage]
        $gc setAntialias [::SWT::staticGet_ON]
        $gc setInterpolation [::SWT::staticGet_HIGH]
        set columnIndex 0
        set rowIndex 0
        set nextBufferedImage {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[expr {[jdiv $index 9] != 0}] && [expr {[jrem $index 9] == 0}]}]} {
                jpostincr rowIndex 1
                set columnIndex 0
            }
            set nextBufferedImage [$bufferedImageArray get $index]
            set imageData [$nextBufferedImage getImageData]
            $gc drawImage $bufferedImage 0 0 [[$bufferedImage getBounds] jget width] [[$bufferedImage getBounds] jget height] [jint [expr {[$imageData jget width] * $columnIndex}]] [jint [expr {[$imageData jget height] * $rowIndex}]] [$imageData jget width] [$imageData jget height]
            jpostincr columnIndex 1
        }
        $gc dispose
        return $bufferedImage
    }
}
jregisterclass {org.allbinary.media.image.ImageSwtRotationUtil} ::ImageSwtRotationUtil

namespace eval ::ImageSwtRotationUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageSwtRotationUtil new]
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
        return [::ImageSwtRotationUtil::staticGet_instance]
    }
}


