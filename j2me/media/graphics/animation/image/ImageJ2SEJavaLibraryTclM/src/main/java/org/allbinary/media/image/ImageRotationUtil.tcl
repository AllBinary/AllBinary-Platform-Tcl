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
        my variable imageJ2SERotationUtil
        set imageJ2SERotationUtil {}
    }
    method initFields_ImageRotationUtil {} {
        my jset imageJ2SERotationUtil [::ImageJ2SERotationUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageRotationUtil
        next
        my initFields_ImageRotationUtil
    }
    

    method rotateImage {originalImage image totalAngle} {
        if {[$image isMutable]} {
            set j2seImage $image
            set newBufferedImage [$j2seImage getImage]
            set originalAwtImage {}
            if {[$originalImage isMutable]} {
                set originalJ2SEImage $originalImage
                set originalAwtImage [$originalJ2SEImage getImage]
            } else {
                set originalJ2SEImage $originalImage
                set originalAwtImage [$originalJ2SEImage getImage]
            }
            [my jget imageJ2SERotationUtil] rotateImage $originalAwtImage $newBufferedImage $totalAngle
        } else {
            ::PreLogUtil::putOE "Not Mutable" [self] "getRotatedImage" [jexception Exception {}]
        }
    }
    

    method createRotatedImage {originalImage rotationInDegrees} {
        set image [[::ImageCreationUtil::getInstance] createImageWH [$originalImage getWidth] [$originalImage getHeight]]
        if {[$image isMutable]} {
            set originalAwtImage {}
            if {[$originalImage isMutable]} {
                set originalJ2SEImage $originalImage
                set originalAwtImage [$originalJ2SEImage getImage]
            } else {
                set originalJ2SEImage $originalImage
                set originalAwtImage [$originalJ2SEImage getImage]
            }
            set j2seImage $image
            set newBufferedImage [$j2seImage getImage]
            set bufferedImage [[my jget imageJ2SERotationUtil] createRotatedImage $originalAwtImage $newBufferedImage $rotationInDegrees]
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


