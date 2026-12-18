# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::ImageModifierUtil]} {
    oo::define ::ImageModifierUtil superclass ::JObject
} else {
oo::class create ::ImageModifierUtil {
    superclass ::JObject
}
}

oo::define ::ImageModifierUtil {
    method initDefaults_ImageModifierUtil {} {
        my variable logUtil imageCopyUtil features
        set logUtil {}
        set imageCopyUtil {}
        set features {}
    }
    method initFields_ImageModifierUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset imageCopyUtil [::ImageCopyUtil::getInstance]
        my jset features [::Features::getInstance]
        return
    }

    constructor {} {
        my initDefaults_ImageModifierUtil
        next
        my initFields_ImageModifierUtil
    }
    
    

    method setBasicColorP {basicColor} {
    }
    

    method setColor {unusedOriginalImage image imageIndex basicColor} {
        set newBufferedImage {}
        if {[$image isMutable]} {
            set swtImage $image
            set newBufferedImage [$swtImage getImage]
        } else {
            set swtImage $image
            set newBufferedImage [$swtImage getImage]
        }
        set r [$basicColor jget red]
        set g [$basicColor jget green]
        set b [$basicColor jget blue]
        set width [$image getWidth]
        set height [$image getHeight]
        set imageData [$newBufferedImage getImageData]
        if {[expr {[$imageData jget depth] == 24}]} {
            set rx 0
            set gx 0
            set bx 0
            set index3 0
            for {set index 0} {[expr {$index < $width}]} {jpostincr index 1} {
                for {set index2 0} {[expr {$index2 < $height}]} {jpostincr index2 1} {
                    set index3 [jint [expr {[jint [expr {$index2 * [$imageData jget bytesPerLine]}]] + [jint [expr {$index * 4}]]}]]
                    set rx [expr {[expr {[[$imageData jget data] get $index3] & 0xFF}] << 16}]
                    set gx [expr {[expr {[[$imageData jget data] get [jint [expr {$index3 + 1}]]] & 0xFF}] << 8}]
                    set bx [expr {[[$imageData jget data] get [jint [expr {$index3 + 2}]]] & 0xFF}]
                    if {[expr {[expr {[expr {$rx != 0}] || [expr {$gx != 0}]}] || [expr {$bx != 0}]}]} {
                        [$imageData jget data] set $index3 [jbyte $r]
                        [$imageData jget data] set [jint [expr {$index3 + 1}]] [jbyte $g]
                        [$imageData jget data] set [jint [expr {$index3 + 2}]] [jbyte $b]
                    }
                }
            }
        }
    }
    

    method changeColor {unusedOriginalImage image imageIndex basicColor} {
        if {[[my jget features] isFeature [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]} {
            if {[expr {[$image getType] >= [::OpenGLESImage::staticGet_TYPE]}]} {
                set openGLESImage [::SwtOpenGLESImageBridge::getOpenGLESImage $image]
                $openGLESImage jset imageProcessor [::ModifierOpenGLESImageProcessor::getInstance]
                [$openGLESImage jget openGLESImageProperties] jset redf [$basicColor getRedComponent]
                [$openGLESImage jget openGLESImageProperties] jset greenf [$basicColor getGreenComponent]
                [$openGLESImage jget openGLESImageProperties] jset bluef [$basicColor getBlueComponent]
                return
            }
        }
        set newBufferedImage {}
        if {[$image isMutable]} {
            set swtImage $image
            set newBufferedImage [$swtImage getImage]
        } else {
            set swtImage $image
            set newBufferedImage [$swtImage getImage]
        }
        set MAX 255.0
        set r [expr {[expr {double([$basicColor jget red])}] / $MAX}]
        set g [expr {[expr {double([$basicColor jget green])}] / $MAX}]
        set b [expr {[expr {double([$basicColor jget blue])}] / $MAX}]
        set rx 0
        set gx 0
        set bx 0
        set imageData [$newBufferedImage getImageData]
        if {[expr {[$imageData jget depth] == 24}]} {
            set size [[$imageData jget data] length]
            for {set index 0} {[expr {$index < $size}]} {set index [jint [expr {$index + 4}]]} {
                set rx [expr {[expr {[[$imageData jget data] get $index] & 0xFF}] << 16}]
                set gx [expr {[expr {[[$imageData jget data] get [jint [expr {$index + 1}]]] & 0xFF}] << 8}]
                set bx [expr {[[$imageData jget data] get [jint [expr {$index + 2}]]] & 0xFF}]
                set rx [jint [jd2i [expr {$rx * $r}]]]
                set gx [jint [jd2i [expr {$gx * $g}]]]
                set bx [jint [jd2i [expr {$bx * $b}]]]
                [$imageData jget data] set $index [jbyte $rx]
                [$imageData jget data] set [jint [expr {$index + 1}]] [jbyte $gx]
                [$imageData jget data] set [jint [expr {$index + 2}]] [jbyte $bx]
            }
        }
    }
    

    method setAlpha {unusedOriginalImage image imageIndex alphaInt} {
        if {[[my jget features] isFeature [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]} {
            if {[expr {[$image getType] >= [::OpenGLESImage::staticGet_TYPE]}]} {
                set openGLESImage [::SwtOpenGLESImageBridge::getOpenGLESImage $image]
                $openGLESImage jset imageProcessor [::ModifierOpenGLESImageProcessor::getInstance]
                [$openGLESImage jget openGLESImageProperties] jset alphaf [expr {[expr {double($alphaInt)}] / 255.0}]
                return
            }
        }
        my setAlphaSWT $image $alphaInt
    }
    

    method setAlphaSWT {image alphaInt} {
        set alpha [jbyte $alphaInt]
        set newBufferedImage {}
        if {[$image isMutable]} {
            set swtImage $image
            set newBufferedImage [$swtImage getImage]
        } else {
            set swtImage $image
            set newBufferedImage [$swtImage getImage]
        }
        [$newBufferedImage getImageData] jset alpha $alpha
    }
    

    method getImageArray {originalImageArray} {
        try {
            set newImageArray [jarray [$originalImageArray length] {} {ClassOrInterfaceType}]
            set size [$newImageArray length]
            set originalImage {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set originalImage [$originalImageArray get $index]
                set image [[my jget imageCopyUtil] createImage $originalImage]
                $newImageArray set $index $image
            }
            return $newImageArray
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] "getImageArray" $e
            return $originalImageArray
        }
    }
    

    method handleImage {imageArray index image} {
    }
    

    method reset {} {
    }
}
jregisterclass {org.allbinary.media.image.ImageModifierUtil} ::ImageModifierUtil

namespace eval ::ImageModifierUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageModifierUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstanceOrCreate {} {
        return [::ImageModifierUtil::staticGet_instance]
    }
}


