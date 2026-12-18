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
# package org.allbinary.media.image.search

if {[info object isa class ::ImageComparisonSearch]} {
    oo::define ::ImageComparisonSearch superclass ::JObject
} else {
oo::class create ::ImageComparisonSearch {
    superclass ::JObject
}
}

oo::define ::ImageComparisonSearch {
    method initDefaults_ImageComparisonSearch {} {
        my variable logUtil commonStrings isSameHeight isSameWidth pixelsThatMatch pixelsIgnored imageHeight imageWidth tolerance nonMatchingPixelVector bufferedImages matchingPercent
        set logUtil {}
        set commonStrings {}
        set isSameHeight false
        set isSameWidth false
        set pixelsThatMatch 0
        set pixelsIgnored 0
        set imageHeight 0
        set imageWidth 0
        set tolerance 0
        set nonMatchingPixelVector {}
        set bufferedImages {}
        set matchingPercent 0.0
    }
    method initFields_ImageComparisonSearch {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        my jset matchingPercent [expr {double([expr {-1}])}]
        return
    }
    
    constructor {bufferedImage bufferedImage2 tolerance} {
        my initDefaults_ImageComparisonSearch
        next
        my initFields_ImageComparisonSearch
        my jset nonMatchingPixelVector [::BasicArrayListD new]
        my setBufferedImages [jarray 2 {} {ClassOrInterfaceType}]
        [my getBufferedImages] set 0 $bufferedImage
        [my getBufferedImages] set 1 $bufferedImage2
        my jset imageHeight [$bufferedImage getHeight]
        my jset imageWidth [$bufferedImage getWidth]
        if {[expr {[$bufferedImage getHeight] != [$bufferedImage2 getHeight]}]} {
            my jset isSameHeight false
            if {[expr {[my jget imageHeight] > [$bufferedImage2 getHeight]}]} {
                my jset imageHeight [$bufferedImage2 getHeight]
            }
        } else {
            my jset isSameHeight true
        }
        if {[expr {[$bufferedImage getWidth] != [$bufferedImage2 getWidth]}]} {
            my jset isSameWidth false
            if {[expr {[my jget imageWidth] > [$bufferedImage2 getWidth]}]} {
                my jset imageWidth [$bufferedImage2 getWidth]
            }
        } else {
            my jset isSameWidth true
        }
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
        return [string cat [string cat [string cat [string cat [string cat [string cat [string cat [string cat "ImageComparisonInfo: " " Number Of Matching Pixels: "] [jstr [my jget pixelsThatMatch]]] "\nNumber Of Non-Matching Pixels: "] [jstr [[my getNonMatchingPixelVector] size]]] "\nNumber Of Pixels Ignored: "] [jstr [my jget pixelsIgnored]]] "\nMatching Percentage: "] [jstr [my getMatchingPercent]]]
    }
    

    method getBufferedImages {} {
        return [my jget bufferedImages]
    }
    

    method setBufferedImages {bufferedImages} {
        my jset bufferedImages $bufferedImages
    }
    

    method getTolerance {} {
        return [my jget tolerance]
    }
    

    method setTolerance {tolerance} {
        my jset tolerance $tolerance
    }
}
jregisterclass {org.allbinary.media.image.search.ImageComparisonSearch} ::ImageComparisonSearch

namespace eval ::ImageComparisonSearch {
}


