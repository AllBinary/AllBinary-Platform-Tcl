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

if {[info object isa class ::ImageRotationUtil]} {
    oo::define ::ImageRotationUtil superclass ::JObject
} else {
oo::class create ::ImageRotationUtil {
    superclass ::JObject
}
}

oo::define ::ImageRotationUtil {
    method initDefaults_ImageRotationUtil {} {
        my variable matrix anchor
        set matrix {}
        set anchor 0
    }
    method initFields_ImageRotationUtil {} {
        my jset matrix [::Matrix new]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageRotationUtil
        next
        my initFields_ImageRotationUtil
    }
    

    method createRotatedImage {originalImage rotationInDegrees} {
        my variable matrix
        set image [[::ImageCreationUtil::getInstance] createImageWH [$originalImage getWidth] [$originalImage getHeight]]
        if {[$image isMutable]} {
            set bitmap [$image getBitmap]
            set width [$bitmap getWidth]
            set height [$bitmap getHeight]
            $matrix setRotate [expr {double($rotationInDegrees)}] [expr {double([expr {$width >> 1}])}] [expr {double([expr {$height >> 1}])}]
            set canvas [$image getCanvas]
            $canvas concat $matrix
            [$image getGraphics] drawImage $originalImage 0 0 [my jget anchor]
            return $image
        } else {
            ::error [jexception Exception "Not Mutable"]
        }
    }
}
jregisterclass {org.allbinary.media.image.ImageRotationUtil} ::ImageRotationUtil

namespace eval ::ImageRotationUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageRotationUtil new]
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
        return [::ImageRotationUtil::staticGet_instance]
    }
}


