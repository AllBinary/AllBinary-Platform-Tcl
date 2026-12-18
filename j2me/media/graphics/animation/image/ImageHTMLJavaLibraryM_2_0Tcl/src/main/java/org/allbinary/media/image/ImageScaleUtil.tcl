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
        my variable playnUtil
        set playnUtil {}
    }
    method initFields_ImageScaleUtil {} {
        my jset playnUtil [::HTMLPlaynUtil::getInstance]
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
        return [my createImageInternal $originalImage $scaleX $scaleY]
    }
    

    method createImageInternal {originalImage scaleX scaleY} {
        set image [[::ImageCreationUtil::getInstance] createImageWH [jint [jd2i [expr {[expr {double([$originalImage getWidth])}] * $scaleX}]]] [jint [jd2i [expr {[expr {double([$originalImage getHeight])}] * $scaleY}]]]]
        if {[$image isMutable]} {
            set originalPlayNImage {}
            if {[$originalImage isMutable]} {
                set originalHTMLImage $originalImage
                set originalPlayNImage [$originalHTMLImage getImage]
            } else {
                set originalHTMLImage $originalImage
                set originalPlayNImage [$originalHTMLImage getImage]
            }
            set htmlImage $image
            set canvasImage [$htmlImage getImage]
            set canvas [[my jget playnUtil] getCanvas $canvasImage]
            $canvas drawScale $originalPlayNImage 0 0 [$image getWidth] [$image getHeight] 0 0 [$originalImage getWidth] [$originalImage getHeight]
            return $image
        } else {
            ::error [jexception Exception "Not Mutable"]
        }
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


