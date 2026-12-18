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

if {[info object isa class ::ImageComparator]} {
    oo::define ::ImageComparator superclass ::JObject
} else {
oo::class create ::ImageComparator {
    superclass ::JObject
}
}

oo::define ::ImageComparator {
    method initDefaults_ImageComparator {} {
        my variable imageComparatorConstraintsInterface
        set imageComparatorConstraintsInterface {}
    }
    method initFields_ImageComparator {} {
        
        return
    }
    
    constructor {imageComparatorConstraintsInterface} {
        my initDefaults_ImageComparator
        next
        my jset imageComparatorConstraintsInterface $imageComparatorConstraintsInterface
    }
    

    method process {imageComparisonInfo point} {
        my variable imageComparatorConstraintsInterface
        set isCollsionWithAvoidRectangles [$imageComparatorConstraintsInterface isCollisionWithAvoidRectangles $point]
        if {[expr {!$isCollsionWithAvoidRectangles}]} {
            set rgb1 [[[$imageComparisonInfo getBufferedImages] get 0] getRGB [$point getX] [$point getY]]
            set rgb2 [[[$imageComparisonInfo getBufferedImages] get 1] getRGB [$point getX] [$point getY]]
            set automaticCacheInterface [::ColorCacheFactory::getInstance]
            set colorInteger [jstr $rgb1]
            set colorCacheable [$automaticCacheInterface get $colorInteger]
            set color [$colorCacheable getColor]
            set colorInteger2 [jstr $rgb2]
            set colorCacheable2 [$automaticCacheInterface get $colorInteger]
            set color2 [$colorCacheable getColor]
            if {[expr {[$imageComparatorConstraintsInterface isColorAllowed 0 $point $color] || [$imageComparatorConstraintsInterface isColorAllowed 1 $point $color2]}]} {
                if {[expr {[expr {abs([jint [expr {$rgb1 - $rgb2}]])}] <= [$imageComparisonInfo getTolerance]}]} {
                    $imageComparisonInfo jpostinc pixelsThatMatch 1
                } else {
                    $imageComparisonInfo add [::PixelDeltaFactory::getInstance [$point getX] [$point getY] $rgb1 $rgb2]
                }
            }
        } else {
            $imageComparisonInfo jpostinc pixelsIgnored 1
        }
    }
    
    method compare {args} {
        if {[llength $args] == 5} {
            lassign $args bufferedImage1 bufferedImage2 frameOne frameTwo tolerance
        return [my compare $bufferedImage1 $bufferedImage2 $frameOne $frameTwo $tolerance [[::StringUtil::getInstance] jget EMPTY_STRING]]
            return
        }
        if {[llength $args] == 6} {
            lassign $args bufferedImage1 bufferedImage2 frameOne frameTwo tolerance name
        if {[expr {[expr {$bufferedImage1 eq {}}] || [expr {$bufferedImage2 eq {}}]}]} {
            ::error [jexception Exception "Input images must not be null."]
        }
        set imageComparisonInfo [::ImageComparisonResult new $name $bufferedImage1 $bufferedImage2 $frameOne $frameTwo $tolerance]
        for {set indexY 0} {[expr {$indexY < [$imageComparisonInfo jget imageHeight]}]} {jpostincr indexY 1} {
            for {set indexX 0} {[expr {$indexX < [$imageComparisonInfo jget imageWidth]}]} {jpostincr indexX 1} {
                my process $imageComparisonInfo [[::PointFactory::getInstance] createXY $indexX $indexY]
                if {[expr {[[$imageComparisonInfo getNonMatchingPixelVector] size] > [[my jget imageComparatorConstraintsInterface] getMaxNonMatchingPixelDeltas]}]} {
                    break
                }
            }
        }
        return $imageComparisonInfo
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.media.image.comparison.ImageComparator} ::ImageComparator

namespace eval ::ImageComparator {
}


