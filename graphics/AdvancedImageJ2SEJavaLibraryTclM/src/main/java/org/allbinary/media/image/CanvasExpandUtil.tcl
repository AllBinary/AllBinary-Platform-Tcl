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

if {[info object isa class ::CanvasExpandUtil]} {
    oo::define ::CanvasExpandUtil superclass ::JObject
} else {
oo::class create ::CanvasExpandUtil {
    superclass ::JObject
}
}

oo::define ::CanvasExpandUtil {
    method initDefaults_CanvasExpandUtil {} {
        my variable logUtil stringUtil
        set logUtil {}
        set stringUtil {}
    }
    method initFields_CanvasExpandUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_CanvasExpandUtil
        next
        my initFields_CanvasExpandUtil
    }
    
    

    method process {imageProcessorInput increaseX increaseY visitor} {
        set imageUtil [::ImageUtil::getInstance]
        set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
        set subBufferedImageArray [jarray [$bufferedImageArray length] {} {ClassOrInterfaceType}]
        set size [$bufferedImageArray length]
        set bufferedImage {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set bufferedImage [$bufferedImageArray get $index]
            $subBufferedImageArray set $index [$imageUtil createBufferedImage $bufferedImage [jint [expr {[$bufferedImage getWidth] + $increaseX}]] [jint [expr {[$bufferedImage getHeight] + $increaseY}]] false]
            $visitor visit [$subBufferedImageArray get $index] [[my jget stringUtil] jget EMPTY_STRING] $index
        }
    }
}
jregisterclass {org.allbinary.media.image.CanvasExpandUtil} ::CanvasExpandUtil

namespace eval ::CanvasExpandUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CanvasExpandUtil new]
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
        return [::CanvasExpandUtil::staticGet_instance]
    }
}


