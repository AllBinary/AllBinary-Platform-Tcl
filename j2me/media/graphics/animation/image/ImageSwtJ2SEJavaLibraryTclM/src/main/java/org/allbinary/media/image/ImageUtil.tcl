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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PaintListener}

if {[info object isa class ::ImageUtil]} {
    oo::define ::ImageUtil superclass ::JObject
} else {
oo::class create ::ImageUtil {
    superclass ::JObject
}
}

oo::define ::ImageUtil {
    method initDefaults_ImageUtil {} {
        my variable logUtil commonStrings commonSeps IIOIMAGE_POOL_NAME CREATE_BUFFERED_IMAGE
        set logUtil {}
        set commonStrings {}
        set commonSeps {}
        set IIOIMAGE_POOL_NAME {}
        set CREATE_BUFFERED_IMAGE {}
    }
    method initFields_ImageUtil {} {
        my jset logUtil [::LogUtil::getInstance]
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
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
        }
    }
    

    method create {width height} {
        set display [[::BareMain::staticGet_shell] getDisplay]
        return [::EclipseImage new $display $width $height]
    }
    

    method createBufferedImage {bufferedImageArray percent scale} {
        set size [$bufferedImageArray length]
        set scaledBufferedImageArray [jarray $size {} {ClassOrInterfaceType}]
        set bufferedImage {}
        set imageData {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set bufferedImage [$bufferedImageArray get $index]
            set imageData [$bufferedImage getImageData]
            set newWidth [jdiv [jint [expr {[$imageData jget width] * $percent}]] 100]
            set newHeight [jdiv [jint [expr {[$imageData jget height] * $percent}]] 100]
            $scaledBufferedImageArray set $index [my createBufferedImage5 $bufferedImage $newWidth $newHeight $scale]
        }
        return $scaledBufferedImageArray
    }
    

    method createBufferedImage2 {bufferedImageArray percent scale} {
        set size [$bufferedImageArray length]
        set scaledBufferedImageArray [jarray $size {} {ClassOrInterfaceType}]
        set bufferedImage {}
        set imageData {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set bufferedImage [$bufferedImageArray get $index]
            set imageData [$bufferedImage getImageData]
            set newWidth [jint [jd2i [expr {[expr {double([$imageData jget width])}] * $percent}]]]
            set newHeight [jint [jd2i [expr {[expr {double([$imageData jget height])}] * $percent}]]]
            $scaledBufferedImageArray set $index [my createBufferedImage5 $bufferedImage $newWidth $newHeight $scale]
        }
        return $scaledBufferedImageArray
    }
    

    method createBufferedImage3 {bufferedImageArray width height scale} {
        set size [$bufferedImageArray length]
        set scaledBufferedImageArray [jarray $size {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $scaledBufferedImageArray set $index [my createBufferedImage5 [$bufferedImageArray get $index] $width $height $scale]
        }
        return $scaledBufferedImageArray
    }
    

    method createBufferedImage4 {bufferedImage newWidth newHeight} {
        return [my createBufferedImage5 $bufferedImage $newWidth $newHeight true]
    }
    

    method createBufferedImage5 {bufferedImage newWidth newHeight scale} {
        return [my createBufferedImage6 $bufferedImage $newWidth $newHeight $scale false]
    }
    

    method createBufferedImage6 {bufferedImage newWidth newHeight scale allowTranslate} {
        my variable logUtil commonSeps CREATE_BUFFERED_IMAGE
        set imageData [$bufferedImage getImageData]
        set width [expr {double([$imageData jget width])}]
        set height [expr {double([$imageData jget height])}]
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
        $logUtil putF [jstr [[[[[[[[[[[[::StringMaker new] appendfloat $width] append [$commonSeps jget FORWARD_SLASH]] appendfloat $height] append [$commonSeps jget COLON]] appendint $newWidth] append [$commonSeps jget FORWARD_SLASH]] appendint $newHeight] append [$commonSeps jget COLON]] appendfloat $widthRatio] append [$commonSeps jget FORWARD_SLASH]] appendfloat $heightRatio]] [self] $CREATE_BUFFERED_IMAGE
        set dx 0.0
        set dy 0.0
        if {[expr {[expr {!$scale}] && $allowTranslate}]} {
            set dx [expr {[expr {[expr {double($newWidth)}] - $width}] / 2.0}]
            set dy [expr {[expr {[expr {double($newHeight)}] - $height}] / 2.0}]
            $logUtil putF [jstr [[[[[::StringMaker new] append "Translate dx: "] appendfloat $dx] append " dy: "] appendfloat $dy]] [self] $CREATE_BUFFERED_IMAGE
        }
        set newBufferedImage [::EclipseImage new [[::BareMain::staticGet_shell] getDisplay] $newWidth $newHeight]
        set gc [::GC new $newBufferedImage]
        set affineTransform [::Transform new [$gc getDevice]]
        $affineTransform scale $ratioX $ratioY
        $affineTransform translate $dx $dy
        $gc setTransform $affineTransform
        $gc setAntialias [::SWT::staticGet_ON]
        $gc setInterpolation [::SWT::staticGet_HIGH]
        $gc drawImage $bufferedImage 0 0 [[$bufferedImage getBounds] jget width] [[$bufferedImage getBounds] jget height] 0 0 $newWidth $newHeight
        $gc dispose
        return $newBufferedImage
    }
    

    method drawTransformedImage {image parent dx dy width height} {
        set imageCanvas [::EclipseCanvas new $parent [::SWT::staticGet_NONE]]
        $imageCanvas addPaintListener [::ImageUtil_ImageUtil_Anon_drawTransformedImage_1 new $dx $dy $image $width $height]
        return $imageCanvas
    }
    

    method toString1 {bufferedImage} {
        set commonLabels [::CommonLabels::getInstance]
        set stringBuffer [::StringMaker new]
        set imageData [$bufferedImage getImageData]
        $stringBuffer append " org.eclipse.swt.graphics.Image: "
        $stringBuffer append [$commonLabels jget WIDTH_LABEL]
        $stringBuffer appendint [$imageData jget width]
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [$imageData jget height]
        $stringBuffer append " Type: "
        $stringBuffer appendint [$imageData jget type]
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

if {[info object isa class ::ImageUtil_ImageUtil_Anon_drawTransformedImage_1]} {
    oo::define ::ImageUtil_ImageUtil_Anon_drawTransformedImage_1 superclass ::PaintListener
} else {
oo::class create ::ImageUtil_ImageUtil_Anon_drawTransformedImage_1 {
    superclass ::PaintListener
}
}

oo::define ::ImageUtil_ImageUtil_Anon_drawTransformedImage_1 {
    method initDefaults_ImageUtil_ImageUtil_Anon_drawTransformedImage_1 {} {
        my variable dx dy image width height
        set dx 0
        set dy 0
        set image {}
        set width 0
        set height 0
    }
    method initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1 {} {
            
            
            
            
            
        return
    }
        
    constructor {dx dy image width height} {
        my initDefaults_ImageUtil_ImageUtil_Anon_drawTransformedImage_1
            next
            my jset dx $dx
            my jset dy $dy
            my jset image $image
            my jset width $width
            my jset height $height
        }
        
        method paintControl {args} {
        if {[llength $args] == 1 && [joverload $args {EclipsePaintEvent}]} {
            lassign $args event
        my variable image
            set gc [$event jget gc]
            set affineTransform [::Transform new [$gc getDevice]]
            $affineTransform translate [my jget dx] [my jget dy]
            $gc setAntialias [::SWT::staticGet_ON]
            $gc setInterpolation [::SWT::staticGet_HIGH]
            $gc drawImage $image 0 0 [[$image getBounds] jget width] [[$image getBounds] jget height] 0 0 [my jget width] [my jget height]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.media.image.ImageUtil_ImageUtil_Anon_drawTransformedImage_1} ::ImageUtil_ImageUtil_Anon_drawTransformedImage_1

namespace eval ::ImageUtil_ImageUtil_Anon_drawTransformedImage_1 {
}


