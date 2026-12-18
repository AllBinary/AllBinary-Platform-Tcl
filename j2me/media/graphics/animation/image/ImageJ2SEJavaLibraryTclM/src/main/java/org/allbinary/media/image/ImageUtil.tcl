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

if {[info object isa class ::ImageUtil]} {
    oo::define ::ImageUtil superclass ::JObject
} else {
oo::class create ::ImageUtil {
    superclass ::JObject
}
}

oo::define ::ImageUtil {
    method initDefaults_ImageUtil {} {
        my variable commonStrings commonSeps IIOIMAGE_POOL_NAME CREATE_BUFFERED_IMAGE
        set commonStrings {}
        set commonSeps {}
        set IIOIMAGE_POOL_NAME {}
        set CREATE_BUFFERED_IMAGE {}
    }
    method initFields_ImageUtil {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset IIOIMAGE_POOL_NAME "IIOIMAGE_POOL_NAME"
        my jset CREATE_BUFFERED_IMAGE "createBufferedImage"
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageUtil
        next
        my initFields_ImageUtil
    }
    

    method getDefaultConfiguration {} {
        set ge [::GraphicsEnvironment::getLocalGraphicsEnvironment]
        set gd [$ge getDefaultScreenDevice]
        return [$gd getDefaultConfiguration]
    }
    

    method create {width height} {
        set graphicsConfiguration [my getDefaultConfiguration]
        return [$graphicsConfiguration createCompatibleImage $width $height [::Transparency::staticGet_TRANSLUCENT]]
    }
    

    method createBufferedImageForResize {bufferedImageArray percent scale} {
        set size [$bufferedImageArray length]
        set scaledBufferedImageArray [jarray $size {} {ClassOrInterfaceType}]
        set bufferedImage {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set bufferedImage [$bufferedImageArray get $index]
            set newWidth [jdiv [jint [expr {[$bufferedImage getWidth] * $percent}]] 100]
            set newHeight [jdiv [jint [expr {[$bufferedImage getHeight] * $percent}]] 100]
            $scaledBufferedImageArray set $index [my createBufferedImage $bufferedImage $newWidth $newHeight $scale]
        }
        return $scaledBufferedImageArray
    }
    

    method createBufferedImage2 {bufferedImageArray percent scale} {
        set size [$bufferedImageArray length]
        set scaledBufferedImageArray [jarray $size {} {ClassOrInterfaceType}]
        set bufferedImage {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set bufferedImage [$bufferedImageArray get $index]
            set newWidth [jint [jd2i [expr {[expr {double([$bufferedImage getWidth])}] * $percent}]]]
            set newHeight [jint [jd2i [expr {[expr {double([$bufferedImage getHeight])}] * $percent}]]]
            $scaledBufferedImageArray set $index [my createBufferedImage $bufferedImage $newWidth $newHeight $scale]
        }
        return $scaledBufferedImageArray
    }
    

    method createBufferedImage3 {bufferedImageArray width height scale} {
        set size [$bufferedImageArray length]
        set scaledBufferedImageArray [jarray $size {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $scaledBufferedImageArray set $index [my createBufferedImage [$bufferedImageArray get $index] $width $height $scale]
        }
        return $scaledBufferedImageArray
    }
    

    method createBufferedImageForSave {bufferedImage newWidth newHeight} {
        return [my createBufferedImage $bufferedImage $newWidth $newHeight true]
    }
    

    method createBufferedImage {bufferedImage newWidth newHeight scale} {
        return [my createBufferedImageAllowTranslate $bufferedImage $newWidth $newHeight $scale false]
    }
    

    method createBufferedImageAllowTranslate {bufferedImage newWidth newHeight scale allowTranslate} {
        set width [expr {double([$bufferedImage getWidth])}]
        set height [expr {double([$bufferedImage getHeight])}]
        set d_newWidth [expr {double($newWidth)}]
        set d_newHeight [expr {double($newHeight)}]
        set widthRatio [expr {$d_newWidth / $width}]
        set heightRatio [expr {$d_newHeight / $height}]
        set ratioX 1.0
        set ratioY 1.0
        if {$scale} {
            set ratioX $widthRatio
            set ratioY $heightRatio
        }
        set affineTransform [::AffineTransform::getScaleInstance $ratioX $ratioY]
        if {[expr {[expr {!$scale}] && $allowTranslate}]} {
            set dx [expr {[expr {[expr {double($newWidth)}] - $width}] / 2.0}]
            set dy [expr {[expr {[expr {double($newHeight)}] - $height}] / 2.0}]
            $affineTransform translate $dx $dy
        }
        set newBufferedImage [::BufferedImage new $newWidth $newHeight [::BufferedImage::staticGet_TYPE_INT_ARGB_PRE]]
        set graphics [$newBufferedImage createGraphics]
        $graphics drawRenderedImage $bufferedImage $affineTransform
        return $newBufferedImage
    }
    

    method createBufferedImageWithLargerCanvas {bufferedImage newWidth newHeight} {
        set width [expr {double([$bufferedImage getWidth])}]
        set height [expr {double([$bufferedImage getHeight])}]
        set d_newWidth [expr {double($newWidth)}]
        set d_newHeight [expr {double($newHeight)}]
        set widthRatio [expr {$d_newWidth / $width}]
        set heightRatio [expr {$d_newHeight / $height}]
        set dx2 [jint [jd2i [expr {[expr {double($newWidth)}] - $width}]]]
        set dy2 [jint [jd2i [expr {[expr {double($newHeight)}] - $height}]]]
        set dx [jdiv $dx2 2]
        set dy [jdiv $dy2 2]
        set dx4 [jdiv $dx2 4]
        set dy4 [jdiv $dy2 4]
        set newBufferedImage [::BufferedImage new $newWidth $newHeight [::BufferedImage::staticGet_TYPE_INT_ARGB_PRE]]
        set graphics [$newBufferedImage createGraphics]
        $graphics drawImage $bufferedImage $dx4 $dy4 {}
        return $newBufferedImage
    }
    

    method convertToBufferedImage {toolkitImage} {
        if {[expr {$toolkitImage eq {}}]} {
            return {}
        }
        set bufferedImage [::BufferedImage new [$toolkitImage getWidth {}] [$toolkitImage getHeight {}] [::BufferedImage::staticGet_TYPE_INT_ARGB]]
        set g2d [$bufferedImage createGraphics]
        $g2d drawImage $toolkitImage 0 0 {}
        $g2d dispose
        return $bufferedImage
    }
    

    method getBufferedImage {image} {
        set bufferedImage {}
        if {[$image isMutable]} {
            set j2seImage $image
            set bufferedImage [$j2seImage getImage]
        } else {
            set j2seImage $image
            set bufferedImage [$j2seImage getImage]
        }
        return $bufferedImage
    }
    

    method toString1 {bufferedImage} {
        set commonLabels [::CommonLabels::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append " BufferedImage -"
        $stringBuffer append [$commonLabels jget WIDTH_LABEL]
        $stringBuffer appendint [$bufferedImage getWidth]
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [$bufferedImage getHeight]
        $stringBuffer append " Type: "
        $stringBuffer appendint [$bufferedImage getType]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.ImageUtil} ::ImageUtil

namespace eval ::ImageUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageUtil new]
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
        return [::ImageUtil::staticGet_instance]
    }
}


