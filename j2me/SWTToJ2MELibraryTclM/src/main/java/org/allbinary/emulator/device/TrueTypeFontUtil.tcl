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
# package org.allbinary.emulator.device
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TrueTypeFontUtilBase}

#TTF
if {[info object isa class ::TrueTypeFontUtil]} {
    oo::define ::TrueTypeFontUtil superclass ::TrueTypeFontUtilBase
} else {
oo::class create ::TrueTypeFontUtil {
    superclass ::TrueTypeFontUtilBase
}
}

oo::define ::TrueTypeFontUtil {
    method initDefaults_TrueTypeFontUtil {} {
        my variable preResourceImageUtil widthFloatArray fontImage widthScale
        set preResourceImageUtil {}
        set widthFloatArray {}
        set fontImage {}
        set widthScale 0.0
    }
    method initFields_TrueTypeFontUtil {} {
        my jset preResourceImageUtil [::PreResourceImageUtil::getInstance]
        
        my jset fontImage [::OpenGLESImage::staticGet_NULL_OPENGL_IMAGE]
        
        return
    }
    
    
    constructor {} {
        my initDefaults_TrueTypeFontUtil
        next 2
        my initFields_TrueTypeFontUtil
        if {[::AvianUtil::isAvian]} {
            my jset widthFloatArray [jarrayfrom [list 1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 961.0 961.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 952.0 952.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0] {FLOAT}]
        } else {
            my jset widthFloatArray [jarrayfrom [list 1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0] {FLOAT}]
        }
        my jset widthScale [expr {[expr {[my jget scale] == 2}] ? 1.2 : 1.0}]
    }
    

    method getFontBitmapGL {gl filename cellSize basicColor} {
        my variable preResourceImageUtil fontImage
        try {
            if {[expr {$fontImage eq [::OpenGLESImage::staticGet_NULL_OPENGL_IMAGE]}]} {
                set canvasStrings [::CanvasStrings::getInstance]
                set openGLCapabilities [::OpenGLCapabilities::getInstance]
                if {[expr {[$openGLCapabilities isTextureSizeValid 1024] && [expr {[my jget scale] == 2}]}]} {
                    set FONT_ATLAS_1024 "/font_1024.png"
                    set image [::Image::createImageFromInputStream [[::ResourceUtil::getInstance] getResourceAsStream $FONT_ATLAS_1024]]
                    $image setName [$canvasStrings jget FONT_ATLAS]
                    my jset fontImage [$preResourceImageUtil encapsulate $image]
                } elseif {[$openGLCapabilities isTextureSizeValid 512]} {
                    set FONT_ATLAS_512 "/font_512.png"
                    set image [::Image::createImageFromInputStream [[::ResourceUtil::getInstance] getResourceAsStream $FONT_ATLAS_512]]
                    $image setName [$canvasStrings jget FONT_ATLAS]
                    my jset fontImage [$preResourceImageUtil encapsulate $image]
                } else {
                    set FONT_ATLAS_512 "/font_512.png"
                    set image [::Image::createImageFromInputStream [[::ResourceUtil::getInstance] getResourceAsStream $FONT_ATLAS_512]]
                    $image setName [$canvasStrings jget FONT_ATLAS]
                    my jset fontImage [$preResourceImageUtil encapsulate $image]
                }
                return $fontImage
            } else {
                return $fontImage
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] [$commonStrings jget EXCEPTION] $e
            ::error [jexception RuntimeException {}]
        }
    }
    

    method saveFontAtlasAsFile {} {
        set image [my getFontBitmap {} [my jget cellSize] [[::BasicColorFactory::getInstance] jget WHITE]]
        set imageLoader [::ImageLoader new]
        set width [$image getWidth]
        set height [$image getHeight]
        set pixels [jarray [jint [expr {$width * $height}]] 0 {INT}]
        $image getRGB $pixels 0 $width 0 0 $width $height
        set imageData [::ImageData new $width $height 32 [::PaletteData new 0xFF0000 0xFF00 0xFF]]
        for {set index 0} {[expr {$index < [$pixels length]}]} {jpostincr index 1} {
            $pixels set $index [expr {[$pixels get $index] & 0xFFFFFF}]
        }
        for {set row 0} {[expr {$row < $height}]} {jpostincr row 1} {
            $imageData setPixels 0 $row $width $pixels [jint [expr {$row * $width}]]
        }
        $imageData jset transparentPixel [$imageData getPixel 0 0]
        $imageLoader jset data [jarrayfrom [list $imageData] {ClassOrInterfaceType}]
        $imageLoader save [string cat [[::CommonSeps::getInstance] jget PERIOD] [[::CanvasStrings::getInstance] jget FONT_ATLAS]] [::SWT::staticGet_IMAGE_PNG]
    }
    
    method getFontBitmap {args} {
        if {[llength $args] == 3} {
            lassign $args filename cellSize basicColor
        set cellsPerRow2 [expr {[my jget CELLS_PER_ROW] * 2}]
        set cellsPerRow3 [expr {[my jget CELLS_PER_ROW] * 3}]
        set cellsPerRow4 [expr {[my jget CELLS_PER_ROW] * 4}]
        set cellsPerRow5 [expr {[my jget CELLS_PER_ROW] * 5}]
        set cellsPerRow6 [expr {[my jget CELLS_PER_ROW] * 6}]
        set cellsPerRow7 [expr {[my jget CELLS_PER_ROW] * 7}]
        set image [::Image::createImage [my jget textureSize] [my jget textureSize]]
        set graphics [$image getGraphics]
        $graphics setColor [junbox $basicColor intValue]
        set biggestHeight 0
        set bounds [::Rectangle new [[::PointFactory::getInstance] createXY 0 0] $cellSize $cellSize]
        set x 0
        set y 0
        for {set index 0} {[expr {$index < [my jget size]}]} {jpostincr index 1} {
            [my jget characterArray] set 0 [[my jget pattern] charAt $index]
            [my jget _characterWidth] set $index [$bounds getMaxX]
            if {[expr {[jint [expr {[$bounds getMaxY] - [[$bounds getPoint] getX]}]] > $biggestHeight}]} {
                set biggestHeight [jint [expr {[$bounds getMaxY] - [[$bounds getPoint] getX]}]]
            }
            set x [expr {[expr {$index % [my jget CELLS_PER_ROW]}] * $cellSize}]
            set x [jint [expr {$x + [expr {$cellSize >> 1}]}]]
            set x [jint [expr {$x - [expr {[[my jget _characterWidth] get $index] >> 1}]}]]
            set y [expr {-[expr {$cellSize >> 1}]}]
            if {[expr {$index >= [my jget CELLS_PER_ROW]}]} {
                set y [jint [expr {$y + $cellSize}]]
            }
            if {[expr {$index >= $cellsPerRow2}]} {
                set y [jint [expr {$y + $cellSize}]]
            }
            if {[expr {$index >= $cellsPerRow3}]} {
                set y [jint [expr {$y + $cellSize}]]
            }
            if {[expr {$index >= $cellsPerRow4}]} {
                set y [jint [expr {$y + $cellSize}]]
            }
            if {[expr {$index >= $cellsPerRow5}]} {
                set y [jint [expr {$y + $cellSize}]]
            }
            if {[expr {$index >= $cellsPerRow6}]} {
                set y [jint [expr {$y + $cellSize}]]
            }
            if {[expr {$index >= $cellsPerRow7}]} {
                set y [jint [expr {$y + $cellSize}]]
            }
            set y [jint [expr {$y + $cellSize}]]
            set y [jint [expr {$y - [expr {$cellSize >> 2}]}]]
            $graphics drawChar [[my jget characterArray] get 0] $x $y 0
        }
        return $image
            return
        }
        return [next {*}$args]
    }
    

    method getFontWidths {filename fontSize} {
        set commonStrings [::CommonStrings::getInstance]
        for {set index 0} {[expr {$index < [my jget size]}]} {jpostincr index 1} {
            [my jget characterArray] set 0 [[my jget pattern] charAt $index]
            if {[expr {[[my jget characterArray] get 0] == [scan " " %c]}]} {
                [my jget _characterWidth] set $index [jdiv $fontSize 4]
            } else {
                set shortPatternIndex [[my jget shortPattern] indexOf [[my jget characterArray] get 0]]
                set w [jint [expr {[jint [jd2i [expr {[[my jget widthFloatArray] get $shortPatternIndex] / 75.0}]]] + 19}]]
                [my jget _characterWidth] set $index $w
                if {[expr {[expr {[[my jget characterArray] get 0] == [scan "." %c]}] || [expr {[[my jget characterArray] get 0] == [scan "1" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[[my jget _characterWidth] get $index] + 4}]
                }
                if {[expr {[expr {[[my jget characterArray] get 0] >= [scan "a" %c]}] && [expr {[[my jget characterArray] get 0] < [scan "k" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[[my jget _characterWidth] get $index] - 2}]
                }
                if {[expr {[expr {[[my jget characterArray] get 0] >= [scan "k" %c]}] && [expr {[[my jget characterArray] get 0] < [scan "v" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[[my jget _characterWidth] get $index] - 4}]
                }
                if {[expr {[expr {[[my jget characterArray] get 0] >= [scan "v" %c]}] && [expr {[[my jget characterArray] get 0] < [scan "z" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[[my jget _characterWidth] get $index] - 8}]
                }
                if {[expr {[[my jget characterArray] get 0] == [scan "D" %c]}]} {
                    [my jget _characterWidth] set $index [expr {[[my jget _characterWidth] get $index] - 4}]
                }
                if {[expr {[expr {[[my jget characterArray] get 0] >= [scan "A" %c]}] && [expr {[[my jget characterArray] get 0] <= [scan "Z" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[[my jget _characterWidth] get $index] - 2}]
                }
            }
            [my jget _characterWidth] set $index [jint [expr {[[my jget _characterWidth] get $index] * [my jget widthScale]}]]
        }
        return [my jget _characterWidth]
    }
}
jregisterclass {org.allbinary.emulator.device.TrueTypeFontUtil} ::TrueTypeFontUtil

namespace eval ::TrueTypeFontUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TrueTypeFontUtil new]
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
        return [::TrueTypeFontUtil::staticGet_instance]
    }
}


