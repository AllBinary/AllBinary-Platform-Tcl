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

if {[info object isa class ::SpriteSplitterUtil]} {
    oo::define ::SpriteSplitterUtil superclass ::JObject
} else {
oo::class create ::SpriteSplitterUtil {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterUtil {
    method initDefaults_SpriteSplitterUtil {} {
        my variable logUtil commonSeps commonStrings ANIMATIONS_LABELS DIRECTIONAL_ANIMATIONS HORIZONTAL_ANIMATIONS HORIZONTAL_SPRITE ROW_NAME _ROW
        set logUtil {}
        set commonSeps {}
        set commonStrings {}
        set ANIMATIONS_LABELS {}
        set DIRECTIONAL_ANIMATIONS {}
        set HORIZONTAL_ANIMATIONS {}
        set HORIZONTAL_SPRITE {}
        set ROW_NAME {}
        set _ROW {}
    }
    method initFields_SpriteSplitterUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset ANIMATIONS_LABELS [jarrayfrom [list "Row Total:" "Column Total:" "Column Total:" "Row Total:" "Column Total:" "Row Total:"] {ClassOrInterfaceType}]
        my jset DIRECTIONAL_ANIMATIONS "Directional DLRU"
        my jset HORIZONTAL_ANIMATIONS "Horizontal Animations"
        my jset HORIZONTAL_SPRITE "Horizontal A=R=Y F=C=X"
        my jset ROW_NAME [jarrayfrom [list "idle" "walk" "attack" "defeat"] {ClassOrInterfaceType}]
        my jset _ROW "_row"
        return
    }

    constructor {} {
        my initDefaults_SpriteSplitterUtil
        next
        my initFields_SpriteSplitterUtil
    }
    
    

    method process {imageProcessorInput totalFrames totalAnimations widthReduction heightReduction increaseWidth increaseHeight spriteType visitor} {
        my variable logUtil commonSeps commonStrings _ROW
        set bufferedImage {}
        set generatedBufferedImageArray {}
        set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
        for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
            set bufferedImage [$bufferedImageArray get $index]
            $logUtil putF $spriteType [self] [$commonStrings jget RUN]
            if {[expr {$spriteType eq [my jget HORIZONTAL_SPRITE]}]} {
                set cellHeight [expr {[$bufferedImage getHeight] / $totalAnimations}]
                set cellWidth [expr {[$bufferedImage getWidth] / $totalFrames}]
                set columns $totalFrames
                set rows $totalAnimations
                set generatedBufferedImageArray [jarrayof $rows {jarray $columns {}}]
                $logUtil putF [string cat [string cat [string cat "Processing Individual Cells columns: " [jstr $columns]] " rows: "] [jstr $rows]] [self] [$commonStrings jget RUN]
                $logUtil putF [string cat [string cat [string cat "Processing Individual Cells cellHeight: " [jstr $cellHeight]] " cellWidth: "] [jstr $cellWidth]] [self] [$commonStrings jget RUN]
                set imageUtil [::ImageUtil::getInstance]
                set nameEnding {}
                set x 0
                set y 0
                for {set index2 0} {[expr {$index2 < $rows}]} {jpostincr index2 1} {
                    set y [jint [expr {$cellHeight * $index2}]]
                    for {set index3 0} {[expr {$index3 < $columns}]} {jpostincr index3 1} {
                        set x [jint [expr {$cellWidth * $index3}]]
                        {*}[$generatedBufferedImageArray rowCommand $index2] set $index3 [$bufferedImage getSubimage [jint [expr {$x + $widthReduction}]] [jint [expr {$y + $heightReduction}]] [jint [expr {$cellWidth - [jint [expr {$widthReduction * 2}]]}]] [jint [expr {$cellHeight - [jint [expr {$heightReduction * 2}]]}]]]
                        if {[expr {[expr {$increaseWidth != 0}] || [expr {$increaseHeight != 0}]}]} {
                            {*}[$generatedBufferedImageArray rowCommand $index2] set $index3 [$imageUtil createBufferedImageAllowTranslate [{*}[$generatedBufferedImageArray rowCommand $index2] get $index3] [jint [expr {$cellWidth + $increaseWidth}]] [jint [expr {$cellHeight + $increaseHeight}]] false true]
                        }
                        set nameEnding [jstr [[[[::StringMaker new] appendint $index2] append [$commonSeps jget UNDERSCORE]] appendint $index3]]
                        $visitor visit [{*}[$generatedBufferedImageArray rowCommand $index2] get $index3] $nameEnding $index
                    }
                }
                $logUtil putF "Processing Rows from Cells" [self] [$commonStrings jget RUN]
                set imageUnifierProperties [::ImageUnifierProperties new]
                $imageUnifierProperties setRows [jstr 1]
                $imageUnifierProperties setColumns [jstr $columns]
                set imageUnifierCell [::ImageUnifierCell new [jstr [jint [expr {$cellWidth - [jint [expr {2 * $widthReduction}]]}]]] [jstr [jint [expr {$cellHeight - [jint [expr {2 * $heightReduction}]]}]]]]
                $imageUnifierProperties setImageUnifierCell $imageUnifierCell
                for {set index2 0} {[expr {$index2 < $rows}]} {jpostincr index2 1} {
                    set y [jint [expr {$cellHeight * $index2}]]
                    set tempBufferedImageArray [jarray $columns {} {ClassOrInterfaceType}]
                    for {set index3 0} {[expr {$index3 < $columns}]} {jpostincr index3 1} {
                        $tempBufferedImageArray set $index3 [{*}[$generatedBufferedImageArray rowCommand $index2] get $index3]
                        set nameEnding [jstr [[[[[::StringMaker new] appendint $index2] append [$commonSeps jget UNDERSCORE]] appendint 1] append $_ROW]]
                    }
                    set generatedBufferedImage [[::ImageUnifierUtil::getInstance] getImage $tempBufferedImageArray $imageUnifierProperties]
                    $visitor visit $generatedBufferedImage $nameEnding $index
                }
            } elseif {[expr {$spriteType eq [my jget HORIZONTAL_ANIMATIONS]}]} {
            } elseif {[expr {$spriteType eq [my jget DIRECTIONAL_ANIMATIONS]}]} {
                set totalFrames2 4
                set cellHeight [expr {[$bufferedImage getHeight] / $totalFrames2}]
                set cellWidth [expr {[$bufferedImage getWidth] / $totalAnimations}]
                set columns $totalAnimations
                set rows $totalFrames2
                set generatedBufferedImageArray [jarrayof $rows {jarray $columns {}}]
                $logUtil putF "Processing Individual Cells for each Direction" [self] [$commonStrings jget RUN]
                set nameEnding {}
                set x 0
                set y 0
                for {set index2 0} {[expr {$index2 < $rows}]} {jpostincr index2 1} {
                    set y [jint [expr {$cellHeight * $index2}]]
                    for {set index3 0} {[expr {$index3 < $columns}]} {jpostincr index3 1} {
                        set x [jint [expr {$cellWidth * $index3}]]
                        {*}[$generatedBufferedImageArray rowCommand $index2] set $index3 [$bufferedImage getSubimage [jint [expr {$x + $widthReduction}]] [jint [expr {$y + $heightReduction}]] [jint [expr {$cellWidth - [jint [expr {$widthReduction * 2}]]}]] [jint [expr {$cellHeight - [jint [expr {$heightReduction * 2}]]}]]]
                        if {[expr {[expr {$increaseWidth != 0}] || [expr {$increaseHeight != 0}]}]} {
                            {*}[$generatedBufferedImageArray rowCommand $index2] set $index3 [[::ImageUtil::getInstance] createBufferedImageAllowTranslate [{*}[$generatedBufferedImageArray rowCommand $index2] get $index3] [jint [expr {$cellWidth + $increaseWidth}]] [jint [expr {$cellHeight + $increaseHeight}]] false true]
                        }
                        set nameEnding [jstr [[[[::StringMaker new] append [[$commonStrings jget DIRECTION_NAME] get $index2]] append [$commonSeps jget UNDERSCORE]] appendint $index3]]
                        $visitor visit [{*}[$generatedBufferedImageArray rowCommand $index2] get $index3] $nameEnding $index
                    }
                }
                set imageUnifierProperties [::ImageUnifierProperties new]
                $imageUnifierProperties setRows [jstr 1]
                $imageUnifierProperties setColumns [jstr $columns]
                set imageUnifierCell [::ImageUnifierCell new [expr {[jstr [jint [expr {$cellWidth - [jint [expr {2 * $widthReduction}]]}]]] + $increaseWidth}] [jstr [jint [expr {[jint [expr {$cellHeight - [jint [expr {2 * $heightReduction}]]}]] + $increaseHeight}]]]]
                $imageUnifierProperties setImageUnifierCell $imageUnifierCell
                $logUtil putF "Processing Rows from Cells for each Direction" [self] [$commonStrings jget RUN]
                for {set index2 0} {[expr {$index2 < $rows}]} {jpostincr index2 1} {
                    set y [jint [expr {$cellHeight * $index2}]]
                    set tempBufferedImageArray [jarray $columns {} {ClassOrInterfaceType}]
                    for {set index3 0} {[expr {$index3 < $columns}]} {jpostincr index3 1} {
                        $tempBufferedImageArray set $index3 [{*}[$generatedBufferedImageArray rowCommand $index2] get $index3]
                        set nameEnding [jstr [[[[[::StringMaker new] append [[$commonStrings jget DIRECTION_NAME] get $index2]] append [$commonSeps jget UNDERSCORE]] appendint 1] append $_ROW]]
                    }
                    set generatedBufferedImage [[::ImageUnifierUtil::getInstance] getImage $tempBufferedImageArray $imageUnifierProperties]
                    $visitor visit $generatedBufferedImage $nameEnding $index
                }
            }
        }
    }
}
jregisterclass {org.allbinary.media.image.SpriteSplitterUtil} ::SpriteSplitterUtil

namespace eval ::SpriteSplitterUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SpriteSplitterUtil new]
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
        return [::SpriteSplitterUtil::staticGet_instance]
    }
}


