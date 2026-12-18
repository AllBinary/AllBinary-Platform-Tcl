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
    }
    method initFields_ImageRotationUtil {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method createRotatedImage {originalImage rotationInDegrees} {
        set image [[::ImageCreationUtil::getInstance] getInstance [$originalImage getWidth] [$originalImage getHeight]]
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
            set canvasSurface [$htmlImage getCanvasSurface $canvasImage]
            $canvasSurface translate [expr {[$originalPlayNImage width] / 2}] [expr {[$originalPlayNImage height] / 2}]
            $canvasSurface rotate [expr {double([expr {toRadians($rotationInDegrees)}])}]
            $canvasSurface drawImage $originalPlayNImage [expr {[expr {-[$originalPlayNImage width]}] / 2}] [expr {[expr {-[$originalPlayNImage height]}] / 2}]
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


