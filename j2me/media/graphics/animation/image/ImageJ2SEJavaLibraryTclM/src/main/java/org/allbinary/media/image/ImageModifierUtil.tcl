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
        my variable imageUtil colorArray
        set imageUtil {}
        set colorArray {}
    }
    method initFields_ImageModifierUtil {} {
        my jset imageUtil [::ImageUtil::getInstance]
        my jset colorArray [jarray 1 0 {INT}]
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
        set newBufferedImage [[my jget imageUtil] getBufferedImage $image]
        set r [$basicColor jget red]
        set g [$basicColor jget green]
        set b [$basicColor jget blue]
        set width [$image getWidth]
        set height [$image getHeight]
        set colorModel {}
        set dataElements {}
        set ax 0
        set rx 0
        set gx 0
        set bx 0
        for {set index 0} {[expr {$index < $width}]} {jpostincr index 1} {
            for {set index2 0} {[expr {$index2 < $height}]} {jpostincr index2 1} {
                set colorModel [$newBufferedImage getColorModel]
                set dataElements [[$newBufferedImage getRaster] getDataElements $index $index2 {}]
                set ax [$colorModel getAlpha $dataElements]
                set rx [$colorModel getRed $dataElements]
                set gx [$colorModel getGreen $dataElements]
                set bx [$colorModel getBlue $dataElements]
                if {[expr {[expr {[expr {$rx != 0}] || [expr {$gx != 0}]}] || [expr {$bx != 0}]}]} {
                    $newBufferedImage setRGB $index $index2 [expr {[expr {[expr {[jint [expr {$ax << 24}]] | [jint [expr {$r << 16}]]}] | [jint [expr {$g << 8}]]}] | [jint $b]}]
                }
            }
        }
    }
    

    method changeColor {unusedOriginalImage image imageIndex basicColor} {
        set newBufferedImage [[my jget imageUtil] getBufferedImage $image]
        set MAX 255.0
        set r [expr {[expr {double([$basicColor jget red])}] / $MAX}]
        set g [expr {[expr {double([$basicColor jget green])}] / $MAX}]
        set b [expr {[expr {double([$basicColor jget blue])}] / $MAX}]
        set width [$image getWidth]
        set height [$image getHeight]
        set colorModel {}
        set dataElements {}
        set ax 0
        set rx 0
        set gx 0
        set bx 0
        for {set index 0} {[expr {$index < $width}]} {jpostincr index 1} {
            for {set index2 0} {[expr {$index2 < $height}]} {jpostincr index2 1} {
                set colorModel [$newBufferedImage getColorModel]
                set dataElements [[$newBufferedImage getRaster] getDataElements $index $index2 {}]
                set ax [$colorModel getAlpha $dataElements]
                set rx [$colorModel getRed $dataElements]
                set gx [$colorModel getGreen $dataElements]
                set bx [$colorModel getBlue $dataElements]
                set rx [jint [jd2i [expr {$rx * $r}]]]
                set gx [jint [jd2i [expr {$gx * $g}]]]
                set bx [jint [jd2i [expr {$bx * $b}]]]
                $newBufferedImage setRGB $index $index2 [expr {[expr {[expr {[jint [expr {$ax << 24}]] | [jint [expr {$rx << 16}]]}] | [jint [expr {$gx << 8}]]}] | $bx}]
            }
        }
    }
    

    method setAlpha {unusedOriginalImage image imageIndex alphaInt} {
        my variable colorArray
        set alpha [jbyte $alphaInt]
        set newBufferedImage [[my jget imageUtil] getBufferedImage $image]
        set width [$image getWidth]
        set height [$image getHeight]
        set raster [$newBufferedImage getAlphaRaster]
        for {set index 0} {[expr {$index < $width}]} {jpostincr index 1} {
            for {set index2 0} {[expr {$index2 < $height}]} {jpostincr index2 1} {
                $raster getPixel $index $index2 $colorArray
                $colorArray set 0 [expr {[jint $alpha] & [$colorArray get 0]}]
                $raster setPixel $index $index2 $colorArray
            }
        }
    }
    

    method getImageArray {originalImageArray} {
        try {
            set newImageArray [jarray [$originalImageArray length] {} {ClassOrInterfaceType}]
            set size [$newImageArray length]
            set originalImage {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set originalImage [$originalImageArray get $index]
                set image [[::ImageCreationUtil::getInstance] createImageWH [$originalImage getWidth] [$originalImage getHeight]]
                [$image getGraphics] drawImage $originalImage 0 0 [::Anchor::staticGet_TOP_LEFT]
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


