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

if {[info object isa class ::CanvasTrimUtil]} {
    oo::define ::CanvasTrimUtil superclass ::JObject
} else {
oo::class create ::CanvasTrimUtil {
    superclass ::JObject
}
}

oo::define ::CanvasTrimUtil {
    method initDefaults_CanvasTrimUtil {} {
        my variable logUtil stringUtil
        set logUtil {}
        set stringUtil {}
    }
    method initFields_CanvasTrimUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_CanvasTrimUtil
        next
        my initFields_CanvasTrimUtil
    }
    
    

    method process {imageProcessorInput cutCanvasFromLeftReduction cutCanvasFromTopReduction cutCanvasFromRightReduction cutCanvasFromBottomReduction visitor} {
        set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
        set subBufferedImageArray [jarray [$bufferedImageArray length] {} {ClassOrInterfaceType}]
        set size [$bufferedImageArray length]
        set bufferedImage {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set bufferedImage [$bufferedImageArray get $index]
            $subBufferedImageArray set $index [$bufferedImage getSubimage $cutCanvasFromLeftReduction $cutCanvasFromTopReduction [expr {[expr {[$bufferedImage getWidth] - $cutCanvasFromLeftReduction}] - $cutCanvasFromRightReduction}] [expr {[expr {[$bufferedImage getHeight] - $cutCanvasFromTopReduction}] - $cutCanvasFromBottomReduction}]]
            $visitor visit [$subBufferedImageArray get $index] [[my jget stringUtil] jget EMPTY_STRING] $index
        }
    }
}
jregisterclass {org.allbinary.media.image.CanvasTrimUtil} ::CanvasTrimUtil

namespace eval ::CanvasTrimUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CanvasTrimUtil new]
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
        return [::CanvasTrimUtil::staticGet_instance]
    }
}


