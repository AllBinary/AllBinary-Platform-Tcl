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

if {[info object isa class ::ImageJ2SERotationUtil]} {
    oo::define ::ImageJ2SERotationUtil superclass ::JObject
} else {
oo::class create ::ImageJ2SERotationUtil {
    superclass ::JObject
}
}

oo::define ::ImageJ2SERotationUtil {
    method initDefaults_ImageJ2SERotationUtil {} {
        my variable imageUtil imageJ2SEUtil TWO_PIE
        set imageUtil {}
        set imageJ2SEUtil {}
        set TWO_PIE 0.0
    }
    method initFields_ImageJ2SERotationUtil {} {
        my jset imageUtil [::ImageUtil::getInstance]
        my jset imageJ2SEUtil [::ImageJ2SEUtil::getInstance]
        my jset TWO_PIE [expr {2.0 * [::Math::staticGet_PI]}]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageJ2SERotationUtil
        next
        my initFields_ImageJ2SERotationUtil
    }
    

    method getRotatedImage {bufferedImage totalAngle} {
        return [my getRotatedImageRadians $bufferedImage [expr {[expr {[my jget TWO_PIE] * [expr {double($totalAngle)}]}] / 360.0}]]
    }
    

    method getRotatedImageRadians {bufferedImage radians} {
        set newBufferedImage [[my jget imageUtil] create [$bufferedImage getWidth {}] [$bufferedImage getHeight {}]]
        return [my drawRotatedImageRadians $bufferedImage $newBufferedImage [$newBufferedImage createGraphics] $radians]
    }
    

    method drawRotatedImageRadians {bufferedImage newBufferedImage g radians} {
        $g rotate $radians [expr {[$newBufferedImage getWidth {}] / 2}] [expr {[$newBufferedImage getHeight {}] / 2}]
        $g drawImage $bufferedImage 0 0 [$bufferedImage getWidth {}] [$bufferedImage getHeight {}] {}
        $g dispose
        return $newBufferedImage
    }
    

    method rotateImage {bufferedImage newBufferedImage totalAngle} {
        set g [$newBufferedImage createGraphics]
        $g setBackground [[my jget imageJ2SEUtil] jget TRANSPARENT_COLOR]
        $g clearRect 0 0 [$newBufferedImage getWidth] [$newBufferedImage getHeight]
        return [my drawRotatedImageRadians $bufferedImage $newBufferedImage $g [expr {[expr {[my jget TWO_PIE] * [expr {double($totalAngle)}]}] / 360.0}]]
    }
    

    method createRotatedImage {bufferedImage newBufferedImage totalAngle} {
        set g [$newBufferedImage createGraphics]
        return [my drawRotatedImageRadians $bufferedImage $newBufferedImage $g [expr {[expr {[my jget TWO_PIE] * [expr {double($totalAngle)}]}] / 360.0}]]
    }
    

    method getRotatedImages {bufferedImage numberOfFrames totalAngle} {
        set bufferedImageArray [jarray $numberOfFrames {} {ClassOrInterfaceType}]
        set arc [expr {[expr {[my jget TWO_PIE] * [expr {double($totalAngle)}]}] / 360.0}]
        set size [$bufferedImageArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set radians [expr {[expr {$arc / [expr {double($size)}]}] * [expr {double($index)}]}]
            $bufferedImageArray set $index [my getRotatedImageRadians $bufferedImage $radians]
        }
        return $bufferedImageArray
    }
    

    method createSpriteImage {bufferedImageArray} {
        set columns 9
        set rows 0
        set size [$bufferedImageArray length]
        if {[expr {$size < $columns}]} {
            set columns $size
        }
        set rows [jdiv $size $columns]
        if {[expr {[jrem $size $columns] != 0}]} {
            jpostincr rows 1
        }
        set firstBufferedImage [$bufferedImageArray get 0]
        set bufferedImage [[my jget imageUtil] create [expr {[$firstBufferedImage getWidth {}] * $columns}] [expr {[$firstBufferedImage getHeight {}] * $rows}]]
        set g [$bufferedImage createGraphics]
        set columnIndex 0
        set rowIndex 0
        set nextBufferedImage {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[expr {[jdiv $index 9] != 0}] && [expr {[jrem $index 9] == 0}]}]} {
                jpostincr rowIndex 1
                set columnIndex 0
            }
            set nextBufferedImage [$bufferedImageArray get $index]
            $g drawImage $nextBufferedImage [expr {[$nextBufferedImage getWidth {}] * $columnIndex}] [expr {[$nextBufferedImage getHeight {}] * $rowIndex}] [$nextBufferedImage getWidth {}] [$nextBufferedImage getHeight {}] {}
            jpostincr columnIndex 1
        }
        $g dispose
        return $bufferedImage
    }
}
jregisterclass {org.allbinary.media.image.ImageJ2SERotationUtil} ::ImageJ2SERotationUtil

namespace eval ::ImageJ2SERotationUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageJ2SERotationUtil new]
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
        return [::ImageJ2SERotationUtil::staticGet_instance]
    }
}


