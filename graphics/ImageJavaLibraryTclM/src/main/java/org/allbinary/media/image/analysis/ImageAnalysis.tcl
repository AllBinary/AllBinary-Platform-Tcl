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
# package org.allbinary.media.image.analysis

if {[info object isa class ::ImageAnalysis]} {
    oo::define ::ImageAnalysis superclass ::JObject
} else {
oo::class create ::ImageAnalysis {
    superclass ::JObject
}
}

oo::define ::ImageAnalysis {
    method initDefaults_ImageAnalysis {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ImageAnalysis {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageAnalysis
        next
        my initFields_ImageAnalysis
    }
    

    method process {bufferedImageArray colorRangeInterface} {
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF [string cat [[::CommonLabels::getInstance] jget START] [jstr $colorRangeInterface]] [self] [$commonStrings jget PROCESS]
        set imageAnalysisResultsArray [jarray [$bufferedImageArray length] {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
            $imageAnalysisResultsArray set $index [::ImageAnalysis::process [$bufferedImageArray get $index] $colorRangeInterface]
        }
        return $imageAnalysisResultsArray
    }
    
    
    
}
jregisterclass {org.allbinary.media.image.analysis.ImageAnalysis} ::ImageAnalysis

namespace eval ::ImageAnalysis {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageAnalysis new]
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
        return [::ImageAnalysis::staticGet_instance]
    }
    proc process {bufferedImage colorRangeInterface} {
        set imageAnalysisResults [::ImageAnalysisResults new]
        set redTotal 0
        set greenTotal 0
        set blueTotal 0
        for {set indexY 0} {[expr {$indexY < [$bufferedImage getHeight]}]} {jpostincr indexY 1} {
            for {set indexX 0} {[expr {$indexX < [$bufferedImage getWidth]}]} {jpostincr indexX 1} {
                set keyInteger [jstr [$bufferedImage getRGB $indexX $indexY]]
                set colorCacheable [[::ColorCacheFactory::getInstance] get $keyInteger]
                set color [$colorCacheable getColor]
                ::ImageAnalysis::processColorRangeResults $imageAnalysisResults $colorRangeInterface $color
                ::ImageAnalysis::processImageColorResults [$imageAnalysisResults getImageColorResults] $colorRangeInterface $color
                set redTotal [jlong [expr {$redTotal + [$color getRed]}]]
                set greenTotal [jlong [expr {$greenTotal + [$color getGreen]}]]
                set blueTotal [jlong [expr {$blueTotal + [$color getBlue]}]]
            }
        }
        set totalPixels [[$imageAnalysisResults getImageColorRangeResults] getTotalPixelsChecked]
        set colorAverage [[$imageAnalysisResults getImageColorResults] getColorAverage]
        $colorAverage setAvgRed [expr {[expr {double($redTotal)}] / [expr {double($totalPixels)}]}]
        $colorAverage setAvgGreen [expr {[expr {double($greenTotal)}] / [expr {double($totalPixels)}]}]
        $colorAverage setAvgBlue [expr {[expr {double($blueTotal)}] / [expr {double($totalPixels)}]}]
        return $imageAnalysisResults
    }
    proc processColorRangeResults {imageAnalysisResults colorRangeInterface color} {
        if {[$colorRangeInterface isInRange $color]} {
            [$imageAnalysisResults getImageColorRangeResults] addMatchingPixelsChecked
        } else {
        }
        [$imageAnalysisResults getImageColorRangeResults] addTotalPixelsChecked
    }
    proc processImageColorResults {imageColorResults colorRangeInterface color} {
        if {[expr {[$color getRed] < [[$imageColorResults getColorRange] getMinRed]}]} {
            [$imageColorResults getColorRange] setMinRed [$color getRed]
        }
        if {[expr {[$color getGreen] < [[$imageColorResults getColorRange] getMinGreen]}]} {
            [$imageColorResults getColorRange] setMinGreen [$color getGreen]
        }
        if {[expr {[$color getBlue] < [[$imageColorResults getColorRange] getMinBlue]}]} {
            [$imageColorResults getColorRange] setMinBlue [$color getBlue]
        }
        if {[expr {[$color getRed] > [[$imageColorResults getColorRange] getMaxRed]}]} {
            [$imageColorResults getColorRange] setMaxRed [$color getRed]
        }
        if {[expr {[$color getGreen] > [[$imageColorResults getColorRange] getMaxGreen]}]} {
            [$imageColorResults getColorRange] setMaxGreen [$color getGreen]
        }
        if {[expr {[$color getBlue] > [[$imageColorResults getColorRange] getMaxBlue]}]} {
            [$imageColorResults getColorRange] setMaxBlue [$color getBlue]
        }
    }
}


