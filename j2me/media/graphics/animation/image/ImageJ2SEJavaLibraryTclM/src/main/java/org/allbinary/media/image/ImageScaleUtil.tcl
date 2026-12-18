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

if {[info object isa class ::ImageScaleUtil]} {
    oo::define ::ImageScaleUtil superclass ::JObject
} else {
oo::class create ::ImageScaleUtil {
    superclass ::JObject
}
}

oo::define ::ImageScaleUtil {
    method initDefaults_ImageScaleUtil {} {
        my variable imageUtil imageJ2SEUtil imageCreationUtil
        set imageUtil {}
        set imageJ2SEUtil {}
        set imageCreationUtil {}
    }
    method initFields_ImageScaleUtil {} {
        my jset imageUtil [::ImageUtil::getInstance]
        my jset imageJ2SEUtil [::ImageJ2SEUtil::getInstance]
        my jset imageCreationUtil [::ImageCreationUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageScaleUtil
        next
        my initFields_ImageScaleUtil
    }
    

    method createImage2 {imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached} {
        return [my createImage3 $imageCache $originalImage $scaleNominatorX $scaleDenominatorX $scaleNominatorY $scaleDenominatorY $cached true]
    }
    

    method createImage3 {imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached mutable} {
        set width [$originalImage getWidth]
        set height [$originalImage getHeight]
        set scaleX [expr {$scaleNominatorX / $scaleDenominatorX}]
        set scaleY [expr {$scaleNominatorY / $scaleDenominatorY}]
        set image {}
        if {$cached} {
            set image [$imageCache get [jclassname [self]] [jint [jd2i [expr {[expr {double($width)}] * $scaleX}]]] [jint [jd2i [expr {[expr {double($height)}] * $scaleY}]]]]
        } else {
            set image [$imageCache get "createImage" [jint [jd2i [expr {[expr {double($width)}] * $scaleX}]]] [jint [jd2i [expr {[expr {double($height)}] * $scaleY}]]]]
        }
        my scale $originalImage $image $scaleX $scaleY true
        return $image
    }
    

    method scale2 {originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY} {
        if {[expr {[expr {[expr {$maxScaleX * [expr {double([$originalImage getWidth])}]}] > [expr {double([[$originalImageArray get 0] getWidth])}]}] || [expr {[expr {$maxScaleY * [expr {double([$originalImage getHeight])}]}] > [expr {double([[$originalImageArray get 0] getHeight])}]}]}]} {
            $originalImageArray set 0 [[my jget imageCreationUtil] createImage [$originalImage getWidth] [$originalImage getHeight] $maxScaleX $maxScaleY]
        }
        my scale $originalImage [$originalImageArray get 0] $scaleX $scaleY false
    }
    

    method scale {originalImage newMaxSizeImage scaleX scaleY clear} {
        my variable imageUtil
        set bufferedImage [$imageUtil getBufferedImage $originalImage]
        set newBufferedImage [$imageUtil getBufferedImage $newMaxSizeImage]
        set at [::AffineTransform::getScaleInstance $scaleX $scaleY]
        set g [$newBufferedImage createGraphics]
        if {$clear} {
            $g setBackground [[my jget imageJ2SEUtil] jget TRANSPARENT_COLOR]
            $g clearRect 0 0 [$newBufferedImage getWidth] [$newBufferedImage getHeight]
        }
        $g drawRenderedImage $bufferedImage $at
        $g dispose
    }
}
jregisterclass {org.allbinary.media.image.ImageScaleUtil} ::ImageScaleUtil

namespace eval ::ImageScaleUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageScaleUtil new]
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
        return [::ImageScaleUtil::staticGet_instance]
    }
}


