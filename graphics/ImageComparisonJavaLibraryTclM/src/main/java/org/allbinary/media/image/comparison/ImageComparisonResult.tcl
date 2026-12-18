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
# package org.allbinary.media.image.comparison

if {[info object isa class ::ImageComparisonResult]} {
    oo::define ::ImageComparisonResult superclass ::JObject
} else {
oo::class create ::ImageComparisonResult {
    superclass ::JObject
}
}

oo::define ::ImageComparisonResult {
    method initDefaults_ImageComparisonResult {} {
        my variable logUtil commonStrings bufferedImages name isSameHeight isSameWidth imageHeight imageWidth nonMatchingPixelVector frameOne frameTwo pixelsThatMatch pixelsIgnored tolerance matchingPercent
        set logUtil {}
        set commonStrings {}
        set bufferedImages {}
        set name {}
        set isSameHeight false
        set isSameWidth false
        set imageHeight 0
        set imageWidth 0
        set nonMatchingPixelVector {}
        set frameOne {}
        set frameTwo {}
        set pixelsThatMatch 0
        set pixelsIgnored 0
        set tolerance 0
        set matchingPercent 0.0
    }
    method initFields_ImageComparisonResult {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset bufferedImages [jarray 2 {} {ClassOrInterfaceType}]
        
        
        
        
        
        
        
        
        
        
        
        my jset matchingPercent [expr {double([expr {-1}])}]
        return
    }
    
    constructor {name bufferedImage bufferedImage2 frameOne frameTwo tolerance} {
        my initDefaults_ImageComparisonResult
        next
        my initFields_ImageComparisonResult
        my jset name $name
        my jset nonMatchingPixelVector [::BasicArrayListD new]
        [my jget bufferedImages] set 0 $bufferedImage
        [my jget bufferedImages] set 1 $bufferedImage2
        my jset frameOne $frameOne
        my jset frameTwo $frameTwo
        my setTolerance 0
        set imageHeight [$bufferedImage getHeight]
        set imageWidth [$bufferedImage getWidth]
        if {[expr {[$bufferedImage getHeight] != [$bufferedImage2 getHeight]}]} {
            my jset isSameHeight false
            if {[expr {$imageHeight > [$bufferedImage2 getHeight]}]} {
                set imageHeight [$bufferedImage2 getHeight]
            }
        } else {
            my jset isSameHeight true
        }
        if {[expr {[$bufferedImage getWidth] != [$bufferedImage2 getWidth]}]} {
            my jset isSameWidth false
            if {[expr {$imageWidth > [$bufferedImage2 getWidth]}]} {
                set imageWidth [$bufferedImage2 getWidth]
            }
        } else {
            my jset isSameWidth true
        }
        my jset imageWidth $imageWidth
        my jset imageHeight $imageHeight
        if {[expr {[expr {![my jget isSameWidth]}] || [expr {![my jget isSameHeight]}]}]} {
            set imageUtil [::ImageUtil::getInstance]
            [my jget logUtil] putF "Images were not the same size? Most likely a resolution change." [self] [[my jget commonStrings] jget CONSTRUCTOR]
            [my jget logUtil] putF [string cat "1: " [$imageUtil toString1 $bufferedImage]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            [my jget logUtil] putF [string cat "2: " [$imageUtil toString1 $bufferedImage2]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method getMatchingPercent {} {
        my variable matchingPercent
        if {[expr {$matchingPercent == [expr {double([expr {-1}])}]}]} {
            my jset matchingPercent [expr {[expr {double([my jget pixelsThatMatch])}] / [expr {double([jint [expr {[my jget imageWidth] * [my jget imageHeight]}]])}]}]
        }
        return $matchingPercent
    }
    

    method add {pixel} {
        [my jget nonMatchingPixelVector] add $pixel
    }
    

    method getNonMatchingPixelVector {} {
        return [my jget nonMatchingPixelVector]
    }
    

    method toString {} {
        return [jstr [[[[[[[[[[[::StringMaker new] append "ImageComparisonInfo: "] append [my jget name]] append " Number Of Matching Pixels: "] appendint [my jget pixelsThatMatch]] append "\nNumber Of Non-Matching Pixels: "] appendint [[my getNonMatchingPixelVector] size]] append "\nNumber Of Pixels Ignored: "] appendint [my jget pixelsIgnored]] append "\nMatching Percentage: "] appendfloat [my getMatchingPercent]]]
    }
    

    method getBufferedImages {} {
        return [my jget bufferedImages]
    }
    

    method getTolerance {} {
        return [my jget tolerance]
    }
    

    method setTolerance {tolerance} {
        my jset tolerance $tolerance
    }
    

    method getFrameOne {} {
        return [my jget frameOne]
    }
    

    method getFrameTwo {} {
        return [my jget frameTwo]
    }
}
jregisterclass {org.allbinary.media.image.comparison.ImageComparisonResult} ::ImageComparisonResult

namespace eval ::ImageComparisonResult {
}


