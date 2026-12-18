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

if {[info object isa class ::MirrorImageUtil]} {
    oo::define ::MirrorImageUtil superclass ::JObject
} else {
oo::class create ::MirrorImageUtil {
    superclass ::JObject
}
}

oo::define ::MirrorImageUtil {
    method initDefaults_MirrorImageUtil {} {
        my variable logUtil imageUtil
        set logUtil {}
        set imageUtil {}
    }
    method initFields_MirrorImageUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset imageUtil [::ImageUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_MirrorImageUtil
        next
        my initFields_MirrorImageUtil
    }
    

    method getImage {bufferedImage verticle horizontal} {
        [my jget logUtil] putF "Starting" [self] "getImage"
        set newBufferedImage [[my jget imageUtil] create [$bufferedImage getWidth {}] [$bufferedImage getHeight {}]]
        set g [$newBufferedImage createGraphics]
        if {$verticle} {
            set tx [::AffineTransform::getScaleInstance 1 [expr {-1}]]
            $tx translate 0 [expr {-[$bufferedImage getHeight {}]}]
            set op [::AffineTransformOp new $tx [::AffineTransformOp::staticGet_TYPE_NEAREST_NEIGHBOR]]
            set bufferedImage [$op filter $bufferedImage {}]
        }
        if {$horizontal} {
            set tx [::AffineTransform::getScaleInstance [expr {-1}] 1]
            $tx translate [expr {-[$bufferedImage getWidth {}]}] 0
            set op [::AffineTransformOp new $tx [::AffineTransformOp::staticGet_TYPE_NEAREST_NEIGHBOR]]
            set bufferedImage [$op filter $bufferedImage {}]
        }
        $g drawImage $bufferedImage 0 0 [$bufferedImage getWidth {}] [$bufferedImage getHeight {}] {}
        $g dispose
        return $newBufferedImage
    }
    

    method getImages {bufferedImage verticle horizontal} {
        set width [$bufferedImage getWidth]
        set height [$bufferedImage getHeight]
        set cellHeight $height
        set cellWidth $height
        set numberOfFramesPerOrientation [jdiv $width $cellWidth]
        set numberOfFrames $numberOfFramesPerOrientation
        if {$verticle} {
            set numberOfFrames [jint [expr {$numberOfFrames * 2}]]
        }
        if {$horizontal} {
            set numberOfFrames [jint [expr {$numberOfFrames * 2}]]
        }
        [my jget logUtil] putF [string cat [string cat [string cat "numberOfFramesPerOrientation: " [jstr $numberOfFramesPerOrientation]] " numberOfFrames: "] [jstr $numberOfFrames]] [self] "getImages"
        set bufferedImageArray [jarray $numberOfFrames {} {ClassOrInterfaceType}]
        set y 0
        for {set index 0} {[expr {$index < $numberOfFramesPerOrientation}]} {jpostincr index 1} {
            set x [jint [expr {$index * $cellWidth}]]
            $bufferedImageArray set $index [$bufferedImage getSubimage $x $y $cellWidth $cellHeight]
        }
        for {set index 0} {[expr {$index < $numberOfFramesPerOrientation}]} {jpostincr index 1} {
            $bufferedImageArray set [jint [expr {$index + $numberOfFramesPerOrientation}]] [my getImage [$bufferedImageArray get $index] $verticle $horizontal]
        }
        return $bufferedImageArray
    }
}
jregisterclass {org.allbinary.media.image.MirrorImageUtil} ::MirrorImageUtil

namespace eval ::MirrorImageUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MirrorImageUtil new]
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
        return [::MirrorImageUtil::staticGet_instance]
    }
}


