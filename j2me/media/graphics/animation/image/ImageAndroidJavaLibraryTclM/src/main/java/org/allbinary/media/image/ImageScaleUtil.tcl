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
        my variable logUtil commonStrings anchor imageBasicArrayList scaledImageBasicArrayList scaleXBasicArrayList scaleYBasicArrayList
        set logUtil {}
        set commonStrings {}
        set anchor 0
        set imageBasicArrayList {}
        set scaledImageBasicArrayList {}
        set scaleXBasicArrayList {}
        set scaleYBasicArrayList {}
    }
    method initFields_ImageScaleUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        my jset imageBasicArrayList [::BasicArrayListD new]
        my jset scaledImageBasicArrayList [::BasicArrayListD new]
        my jset scaleXBasicArrayList [::BasicArrayListD new]
        my jset scaleYBasicArrayList [::BasicArrayListD new]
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
        set scaleX [expr {$scaleNominatorX / $scaleDenominatorX}]
        set scaleY [expr {$scaleNominatorY / $scaleDenominatorY}]
        return [my createImage $imageCache $originalImage $scaleX $scaleY $cached]
    }
    

    method createImage {imageCache originalImage scaleX scaleY cached} {
        my variable imageBasicArrayList scaledImageBasicArrayList scaleXBasicArrayList scaleYBasicArrayList
        set originalAndroidImage $originalImage
        set originalBitmap [$originalAndroidImage getBitmap]
        set width [jint [jd2i [expr {[expr {double([$originalBitmap getWidth])}] * $scaleX}]]]
        set height [jint [jd2i [expr {[expr {double([$originalBitmap getHeight])}] * $scaleY}]]]
        set index [$imageBasicArrayList indexOf $originalImage]
        set alreadyAvailable false
        if {[expr {$index >= 0}]} {
            set scaleX2Float [$scaleXBasicArrayList get $index]
            set scaleX2 [junbox $scaleX2Float floatValue]
            set scaleY2Float [$scaleYBasicArrayList get $index]
            set scaleY2 [junbox $scaleY2Float floatValue]
            if {[expr {[expr {$scaleX2 == $scaleX}] && [expr {$scaleY2 == $scaleY}]}]} {
                set alreadyAvailable true
            }
        }
        if {$alreadyAvailable} {
            return [$scaledImageBasicArrayList get $index]
        } else {
            set scaledImage [my getScaledImage $imageCache $originalImage $scaleX $scaleY $width $height $cached]
            $imageBasicArrayList add $originalImage
            $scaledImageBasicArrayList add $scaledImage
            $scaleXBasicArrayList add $scaleX
            $scaleYBasicArrayList add $scaleY
            return $scaledImage
        }
    }
    

    method getScaledImage {imageCache originalImage scaleX scaleY width height cached} {
        set image [::NullImage::staticGet_NULL_IMAGE]
        if {$cached} {
            set image [$imageCache get [jclassname [self]] $width $height]
        } else {
            set image [$imageCache get [[my jget commonStrings] jget CREATE_IMAGE] $width $height]
        }
        if {[$image isMutable]} {
            set matrix [::Matrix new]
            my scale $image $matrix $scaleX $scaleY
            [$image getGraphics] drawImage $originalImage 0 0 [my jget anchor]
            return $image
        } else {
            ::error [jexception Exception "Not Mutable"]
        }
    }
    

    method scale {image matrix scaleX scaleY} {
        $matrix setScale $scaleX $scaleY
        set canvas [$image getCanvas]
        $canvas concat $matrix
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


