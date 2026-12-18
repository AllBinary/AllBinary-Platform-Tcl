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
        my variable logUtil commonStrings imageCopyUtil gameFeatureFactory features NO_COPY
        set logUtil {}
        set commonStrings {}
        set imageCopyUtil {}
        set gameFeatureFactory {}
        set features {}
        set NO_COPY {}
    }
    method initFields_ImageScaleUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageCopyUtil [::ImageCopyUtil::getInstance]
        my jset gameFeatureFactory [::GameFeatureFactory::getInstance]
        my jset features [::Features::getInstance]
        my jset NO_COPY "SWT should not copy images after initial loading as the alpha is not honored"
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
        if {[expr {![[my jget features] isFeature [[my jget gameFeatureFactory] jget POST_IMAGE_LOADING_MODIFICATION]]}]} {
            [my jget logUtil] putF [my jget NO_COPY] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            return $originalImage
        }
        set width [$originalImage getWidth]
        set height [$originalImage getHeight]
        set scaleX [expr {$scaleNominatorX / $scaleDenominatorX}]
        set scaleY [expr {$scaleNominatorY / $scaleDenominatorY}]
        set scaledImage [[my jget imageCopyUtil] createImageWH $originalImage [jint [jd2i [expr {$scaleX * [expr {double($width)}]}]]] [jint [jd2i [expr {$scaleY * [expr {double($height)}]}]]] $mutable]
        return $scaledImage
    }
    

    method scale2 {originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY} {
        my scale $originalImage $originalImageArray $ximageToShowArray $unused $scaleX $scaleY $maxScaleX $maxScaleY true
    }
    

    method scale {originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY mutable} {
        set width [$originalImage getWidth]
        set height [$originalImage getHeight]
        set scaledImage [[my jget imageCopyUtil] createImageWH $originalImage [jint [jd2i [expr {$scaleX * [expr {double($width)}]}]]] [jint [jd2i [expr {$scaleY * [expr {double($height)}]}]]] $mutable]
        $originalImageArray set 0 $scaledImage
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


