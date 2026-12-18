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
        my variable playnUtil
        set playnUtil {}
    }
    method initFields_ImageRotationUtil {} {
        my jset playnUtil [::HTMLPlaynUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageRotationUtil
        next
        my initFields_ImageRotationUtil
    }
    

    method rotateImage {originalImage image totalAngle} {
        if {[$image isMutable]} {
            set htmlImage $image
            set canvasImage [$htmlImage getImage]
            set canvas [[my jget playnUtil] getCanvas $canvasImage]
            $canvas save
            $canvas clear
            $canvas translate [jdiv [$originalImage getWidth] 2] [jdiv [$originalImage getHeight] 2]
            set image2 [my rotateImageCanvasSurface $originalImage $image $canvas $totalAngle]
            my drawImage $originalImage $image $canvas
            $canvas restore
            return $image2
        } else {
            return {}
        }
    }
    

    method rotateImageCanvasSurfaceClear {originalImage image canvasSurface totalAngle} {
        if {[$image isMutable]} {
            $canvasSurface translate [jdiv [expr {-[$originalImage getWidth]}] 2] [jdiv [expr {-[$originalImage getHeight]}] 2]
            $canvasSurface clear
            $canvasSurface translate [jdiv [$originalImage getWidth] 2] [jdiv [$originalImage getHeight] 2]
            return [my rotateImageCanvasSurface $originalImage $image $canvasSurface $totalAngle]
        } else {
            return {}
        }
    }
    

    method rotateImageCanvasSurface {originalImage image canvasSurface totalAngle} {
        if {[$image isMutable]} {
            $canvasSurface rotate [expr {double([expr {toRadians($totalAngle)}])}]
            return $image
        } else {
            return {}
        }
    }
    

    method drawImage {originalImage image canvasSurface} {
        set originalPlayNImage {}
        if {[$originalImage isMutable]} {
            set originalHTMLImage $originalImage
            set originalPlayNImage [$originalHTMLImage getImage]
        } else {
            set originalHTMLImage $originalImage
            set originalPlayNImage [$originalHTMLImage getImage]
        }
        $canvasSurface draw $originalPlayNImage [jdiv [expr {-[$originalImage getWidth]}] 2] [jdiv [expr {-[$originalImage getHeight]}] 2]
    }
    

    method createRotatedImage {originalImage rotationInDegrees} {
        set image [[::ImageCreationUtil::getInstance] createImageWH [$originalImage getWidth] [$originalImage getHeight]]
        set rotatedImage [my rotateImage $originalImage $image $rotationInDegrees]
        if {[expr {$rotatedImage eq {}}]} {
            ::error [jexception Exception "Not Mutable"]
        }
        return $rotatedImage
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


