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
        my variable logUtil preResourceImageUtil realFontSize fontImage
        set logUtil {}
        set preResourceImageUtil {}
        set realFontSize 0
        set fontImage {}
    }
    method initFields_TrueTypeFontUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset preResourceImageUtil [::PreResourceImageUtil::getInstance]
        my jset realFontSize 18
        my jset fontImage [::OpenGLESImage::staticGet_NULL_OPENGL_IMAGE]
        return
    }
    
    
    constructor {} {
        my initDefaults_TrueTypeFontUtil
        next 1
        my initFields_TrueTypeFontUtil
    }
    

    method saveFontAtlasAsFile {} {
        try {
            set commonStrings [::CommonStrings::getInstance]
            set file [[[::ResourceUtil::getInstance] getContext] getFilesDir]
            set path [string cat [jstr [$file getAbsolutePath]] [[::CanvasStrings::getInstance] jget FONT_ATLAS]]
            [my jget logUtil] putF $path [self] [$commonStrings jget CONSTRUCTOR]
            set fos [::FileOutputStream new $path]
            set bitmap [[[[my jget fontImage] jget openGLBitmap] getImage] getBitmap]
            $bitmap compress [[::Bitmap::staticGet_CompressFormat] jget PNG] 100 $fos
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] [$commonStrings jget EXCEPTION] $e
        }
    }
    

    method getFontBitmapGL {gl filename cellSize basicColor} {
        my variable fontImage
        if {[expr {$fontImage eq [::OpenGLESImage::staticGet_NULL_OPENGL_IMAGE]}]} {
            set cellsPerRow2 [expr {[my jget CELLS_PER_ROW] * 2}]
            set cellsPerRow3 [expr {[my jget CELLS_PER_ROW] * 3}]
            set cellsPerRow4 [expr {[my jget CELLS_PER_ROW] * 4}]
            set cellsPerRow5 [expr {[my jget CELLS_PER_ROW] * 5}]
            set cellsPerRow6 [expr {[my jget CELLS_PER_ROW] * 6}]
            set cellsPerRow7 [expr {[my jget CELLS_PER_ROW] * 7}]
            set typeface [::Typeface::staticGet_DEFAULT]
            set textureSize [my getAsTextureSize [expr {[my jget CELLS_PER_ROW] * $cellSize}]]
            set bitmap [::Bitmap::createBitmap $textureSize $textureSize [[::Bitmap::staticGet_Config] jget ARGB_8888]]
            set canvas [::Canvas new $bitmap]
            set paint [::Paint new]
            $paint setTypeface $typeface
            $paint setTextSize [expr {double([my jget realFontSize])}]
            $paint setAlpha [jint [$basicColor jget alpha]]
            $paint setColor [junbox $basicColor intValue]
            set biggestHeight 0
            set bounds [::Rect new]
            set x 0
            set y 0
            for {set index 0} {[expr {$index < [my jget size]}]} {jpostincr index 1} {
                [my jget characterArray] set 0 [[my jget pattern] charAt $index]
                $paint getTextBounds [my jget characterArray] 0 1 $bounds
                [my jget _characterWidth] set $index [$bounds jget right]
                if {[expr {[expr {[$bounds jget bottom] - [$bounds jget top]}] > $biggestHeight}]} {
                    set biggestHeight [expr {[$bounds jget bottom] - [$bounds jget top]}]
                }
                set x [expr {[expr {$index % [my jget CELLS_PER_ROW]}] * $cellSize}]
                set x [jint [expr {$x + [expr {$cellSize >> 1}]}]]
                set x [jint [expr {$x - [expr {[[my jget _characterWidth] get $index] >> 1}]}]]
                set y 0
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
                $canvas drawText [my jget characterArray] 0 1 [expr {[expr {double($x)}] - 3.0}] [expr {[expr {double($y)}] - 6.0}] $paint
            }
            $canvas save
            set image [::AndroidImmutableImage::create $bitmap]
            my jset fontImage [[my jget preResourceImageUtil] encapsulate $image]
            return $fontImage
        } else {
            return $fontImage
        }
    }
    

    method getFontWidths {filename fontSize} {
        set typeface [::Typeface::staticGet_DEFAULT]
        set paint [::Paint new]
        $paint setTypeface $typeface
        $paint setTextSize [expr {double($fontSize)}]
        $paint setARGB 255 255 255 255
        set bounds [::Rect new]
        for {set index 0} {[expr {$index < [my jget size]}]} {jpostincr index 1} {
            [my jget characterArray] set 0 [[my jget pattern] charAt $index]
            $paint getTextBounds [my jget characterArray] 0 1 $bounds
            if {[expr {$index < [my jget lastCapIndex]}]} {
                if {[expr {[[my jget characterArray] get 0] == [scan "1" %c]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] + 3}]
                } elseif {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[[my jget characterArray] get 0] == [scan "J" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "V" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "2" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "9" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "I" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "N" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "U" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] + 1}]
                } elseif {[expr {[expr {[expr {[expr {[[my jget characterArray] get 0] == [scan "4" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "C" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "E" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "O" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 2}]
                } elseif {[expr {[expr {[expr {[expr {[expr {[expr {[[my jget characterArray] get 0] == [scan "B" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "D" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "G" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "H" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "T" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "W" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 3}]
                } elseif {[expr {[expr {[expr {[[my jget characterArray] get 0] == [scan "A" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "Q" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "R" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 5}]
                } elseif {[expr {[[my jget characterArray] get 0] == [scan "M" %c]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 6}]
                } elseif {[expr {[[my jget characterArray] get 0] == [scan "m" %c]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 8}]
                } else {
                    [my jget _characterWidth] set $index [$bounds jget right]
                }
            } else {
                if {[expr {[[my jget characterArray] get 0] == [scan " " %c]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] + 10}]
                } elseif {[expr {[expr {[expr {[expr {[expr {[expr {[[my jget characterArray] get 0] == [scan "l" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "i" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "j" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "." %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "!" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "|" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] + 6}]
                } elseif {[expr {[expr {[expr {[expr {[[my jget characterArray] get 0] == [scan "f" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "t" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "u" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "v" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] + 1}]
                } elseif {[expr {[[my jget characterArray] get 0] == [scan "r" %c]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] + 2}]
                } elseif {[expr {[expr {[expr {[expr {[[my jget characterArray] get 0] == [scan "a" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "b" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "g" %c]}]}] || [expr {[[my jget characterArray] get 0] == [scan "u" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 1}]
                } elseif {[expr {[expr {[[my jget characterArray] get 0] == [scan "o" %c]}] || [expr {[[my jget characterArray] get 0] == [scan "e" %c]}]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 2}]
                } elseif {[expr {[[my jget characterArray] get 0] == [scan "m" %c]}]} {
                    [my jget _characterWidth] set $index [expr {[$bounds jget right] - 7}]
                } else {
                    [my jget _characterWidth] set $index [$bounds jget right]
                }
            }
        }
        [my jget _characterWidth] set 0 [jint [expr {[expr {$fontSize >> 1}] - 2}]]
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


