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

if {[info object isa class ::ImagesRatioUtil]} {
    oo::define ::ImagesRatioUtil superclass ::JObject
} else {
oo::class create ::ImagesRatioUtil {
    superclass ::JObject
}
}

oo::define ::ImagesRatioUtil {
    method initDefaults_ImagesRatioUtil {} {
        my variable logUtil imageUtil
        set logUtil {}
        set imageUtil {}
    }
    method initFields_ImagesRatioUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset imageUtil [::ImageUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImagesRatioUtil
        next
        my initFields_ImagesRatioUtil
    }
    

    method isEqual {bufferedImageArray totalImages} {
        set end $totalImages
        if {[expr {[$bufferedImageArray length] < $totalImages}]} {
            set end [$bufferedImageArray length]
        }
        set ratio [expr {[expr {double([[$bufferedImageArray get 0] getWidth])}] / [expr {double([[$bufferedImageArray get 0] getHeight])}]}]
        for {set index 1} {[expr {$index < $end}]} {jpostincr index 1} {
            if {[expr {$ratio != [expr {[expr {double([[$bufferedImageArray get $index] getWidth])}] / [expr {double([[$bufferedImageArray get $index] getHeight])}]}]}]} {
                return false
            }
        }
        return true
    }
    

    method getAverage {bufferedImageArray totalImages} {
        set ratio 0.0
        set end $totalImages
        if {[expr {[$bufferedImageArray length] < $totalImages}]} {
            set end [$bufferedImageArray length]
        }
        for {set index 0} {[expr {$index < $end}]} {jpostincr index 1} {
            set ratio [expr {$ratio + [expr {[expr {double([[$bufferedImageArray get $index] getWidth])}] / [expr {double([[$bufferedImageArray get $index] getHeight])}]}]}]
        }
        return [expr {$ratio / [expr {double($end)}]}]
    }
    
    method fudge {args} {
        if {[llength $args] == 2} {
            lassign $args bufferedImage ratio
        my variable logUtil
        set imageRatio [expr {[expr {double([$bufferedImage getWidth])}] / [expr {double([$bufferedImage getHeight])}]}]
        set point [::Point new]
        set newHeight [$bufferedImage getHeight]
        set newWidth [$bufferedImage getWidth]
        if {[expr {$ratio > $imageRatio}]} {
            set newWidth [jint [jd2i [expr {[expr {double([$bufferedImage getHeight])}] * $ratio}]]]
            $point jset x [jdiv [jint [expr {$newWidth - [$bufferedImage getWidth]}]] 2]
        } else {
            set newHeight [jint [jd2i [expr {[expr {double([$bufferedImage getWidth])}] / $ratio}]]]
            $point jset y [jdiv [jint [expr {$newHeight - [$bufferedImage getHeight]}]] 2]
        }
        set commonLabels [::CommonLabels::getInstance]
        $logUtil putF [string cat [string cat [string cat [string cat [string cat [string cat [string cat [string cat [string cat [$commonLabels jget WIDTH_LABEL] [jstr [$bufferedImage getWidth]]] " newWidth: "] [jstr $newWidth]] [$commonLabels jget HEIGHT_LABEL]] [jstr [$bufferedImage getHeight]]] " newHeight: "] [jstr $newHeight]] " needed ratio: "] [jstr [expr {[expr {double($newWidth)}] / [expr {double($newHeight)}]}]]] [self] "fudge"
        set newBufferedImage [[my jget imageUtil] create $newWidth $newHeight]
        set g [$newBufferedImage createGraphics]
        if {[expr {[$point jget x] > 0}]} {
            set firstColumnBufferedImage [$bufferedImage getSubimage 0 0 1 [$bufferedImage getHeight]]
            set lastColumnBufferedImage [$bufferedImage getSubimage [jint [expr {[$bufferedImage getWidth] - 1}]] 0 1 [$bufferedImage getHeight]]
            $logUtil putF "Draw some columns to fill in gap" [self] "fudge"
            for {set index 0} {[expr {$index < [$point jget x]}]} {jpostincr index 1} {
                $g drawImage $firstColumnBufferedImage $index 0 {}
                $g drawImage $lastColumnBufferedImage [jint [expr {$newWidth - $index}]] 0 {}
            }
        }
        if {[expr {[$point jget y] > 0}]} {
            set firstRowBufferedImage [$bufferedImage getSubimage 0 0 [$bufferedImage getWidth] 1]
            set lastRowBufferedImage [$bufferedImage getSubimage 0 [jint [expr {[$bufferedImage getHeight] - 1}]] [$bufferedImage getWidth] 1]
            $logUtil putF "Draw some rows to fill in gap" [self] "fudge"
            for {set index 0} {[expr {$index < [$point jget y]}]} {jpostincr index 1} {
                $g drawImage $firstRowBufferedImage 0 $index {}
                $g drawImage $lastRowBufferedImage 0 [jint [expr {$newHeight - $index}]] {}
            }
        }
        $g drawImage $bufferedImage [$point jget x] [$point jget y] [$bufferedImage getWidth] [$bufferedImage getHeight] {}
        return $newBufferedImage
            return
        }
        if {[llength $args] == 3} {
            lassign $args bufferedImageArray totalImages ratio
        set end $totalImages
        if {[expr {[$bufferedImageArray length] < $totalImages}]} {
            set end [$bufferedImageArray length]
        }
        set fudgedBufferedImageArray [jarray $end {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < $end}]} {jpostincr index 1} {
            $fudgedBufferedImageArray set $index [my fudge [$bufferedImageArray get $index] $ratio]
        }
        return $fudgedBufferedImageArray
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.media.image.ImagesRatioUtil} ::ImagesRatioUtil

namespace eval ::ImagesRatioUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImagesRatioUtil new]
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
        return [::ImagesRatioUtil::staticGet_instance]
    }
}


