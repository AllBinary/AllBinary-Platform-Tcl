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
# package org.allbinary.media.image.comparison.motion

if {[info object isa class ::MotionRectanglesImageInputOutput]} {
    oo::define ::MotionRectanglesImageInputOutput superclass ::JObject
} else {
oo::class create ::MotionRectanglesImageInputOutput {
    superclass ::JObject
}
}

oo::define ::MotionRectanglesImageInputOutput {
    method initDefaults_MotionRectanglesImageInputOutput {} {
        my variable logUtil NUMBER_OF_IMAGES
        set logUtil {}
        set NUMBER_OF_IMAGES 0
    }
    method initFields_MotionRectanglesImageInputOutput {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset NUMBER_OF_IMAGES 1
        return
    }
    
    constructor {} {
        my initDefaults_MotionRectanglesImageInputOutput
        next
        my initFields_MotionRectanglesImageInputOutput
    }
    
    method save {args} {
        if {[llength $args] == 1} {
            lassign $args frame
        set commonStrings [::CommonStrings::getInstance]
        set motionRectanglesResultsFrameCacheable [[::AllMotionRectanglesResultsCacheSingleton::getInstance] get $frame]
        if {[expr {$motionRectanglesResultsFrameCacheable ne {}}]} {
            set motionRectangles [$motionRectanglesResultsFrameCacheable getMotionRectangles]
            my save $motionRectangles $frame
            set motionRectanglesResultsFrameCacheable [[::ConsolidatedMotionRectanglesResultsCacheSingleton::getInstance] get $frame]
            set motionRectangles [$motionRectanglesResultsFrameCacheable getMotionRectangles]
            my save $motionRectangles $frame
            set motionRectanglesResultsFrameCacheable [[::ConstrainedMotionRectanglesResultsCacheSingleton::getInstance] get $frame]
            set motionRectangles [$motionRectanglesResultsFrameCacheable getMotionRectangles]
            my save $motionRectangles $frame
        } else {
            [my jget logUtil] putF [string cat "No Motion Rectangle Results for Frame: " [jstr $frame]] [self] [$commonStrings jget SAVE]
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args motionRectangles frame
        my variable logUtil NUMBER_OF_IMAGES
        set commonStrings [::CommonStrings::getInstance]
        set filePathStringBuffer [::StringMaker new]
        $filePathStringBuffer append [::ImageOutputData::staticGet_SAVE_PATH]
        $filePathStringBuffer append [::LongUtil::fillIn [jstr $frame]]
        $filePathStringBuffer append "_"
        $filePathStringBuffer append [$motionRectangles getName]
        set filePathStringBuffer1 [::StringMaker new]
        $filePathStringBuffer1 append [jstr $filePathStringBuffer]
        $filePathStringBuffer1 append "_1"
        $filePathStringBuffer1 append [[[::MediaDataFactory::getInstance] jget JPG] getExtension]
        set filePathStringBuffer2 [::StringMaker new]
        $filePathStringBuffer2 append [jstr $filePathStringBuffer]
        $filePathStringBuffer2 append "_2"
        $filePathStringBuffer2 append [[[::MediaDataFactory::getInstance] jget JPG] getExtension]
        set filePathStringBuffer3 [::StringMaker new]
        $filePathStringBuffer3 append [jstr $filePathStringBuffer]
        $filePathStringBuffer3 append [[[::MediaDataFactory::getInstance] jget JPG] getExtension]
        $logUtil putF [string cat "Motion Image File Path 1: " [jstr $filePathStringBuffer1]] [self] [$commonStrings jget SAVE]
        $logUtil putF [string cat "Motion Image File Path 2: " [jstr $filePathStringBuffer2]] [self] [$commonStrings jget SAVE]
        $logUtil putF [string cat "Motion Image File Path 2: " [jstr $filePathStringBuffer3]] [self] [$commonStrings jget SAVE]
        set bufferedImageCacheables [jarray $NUMBER_OF_IMAGES {} {ClassOrInterfaceType}]
        set imageComparisonInfo [$motionRectangles getImageComparisonResult]
        set originalBufferedImage [[$imageComparisonInfo getBufferedImages] get 0]
        set bufferedImageInfo [::BufferedImageInfoFactory::getInstance [$imageComparisonInfo jget imageWidth] [$imageComparisonInfo jget imageHeight] [$originalBufferedImage getType]]
        set poolInterface [::BufferedImagePoolSingleton::getInstance]
        for {set index 0} {[expr {$index < $NUMBER_OF_IMAGES}]} {jpostincr index 1} {
            $bufferedImageCacheables set $index [$poolInterface remove $bufferedImageInfo]
        }
        [[$bufferedImageCacheables get 0] getBufferedImage] setData [[[$imageComparisonInfo getBufferedImages] get 1] getData]
        if {[expr {$NUMBER_OF_IMAGES > 1}]} {
            [[$bufferedImageCacheables get 1] getBufferedImage] setData [[[$imageComparisonInfo getBufferedImages] get 1] getData]
        }
        set bufferedImageGraphicsArray {}
        set bufferedImageGraphicsArray [jarray $NUMBER_OF_IMAGES {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < $NUMBER_OF_IMAGES}]} {jpostincr index 1} {
            $bufferedImageGraphicsArray set $index [[[$bufferedImageCacheables get $index] getBufferedImage] getGraphics]
        }
        set rectangelList [$motionRectangles getVector]
        set size [$rectangelList size]
        for {set index2 0} {[expr {$index2 < $size}]} {jpostincr index2 1} {
            set motionRectangle [$rectangelList get $index2]
            set rectangle [$motionRectangle getRectangle]
            for {set index 0} {[expr {$index < $NUMBER_OF_IMAGES}]} {jpostincr index 1} {
                [$bufferedImageGraphicsArray get $index] setColor [::Color::staticGet_ORANGE]
                [$bufferedImageGraphicsArray get $index] drawRect [$rectangle jget x] [$rectangle jget y] [$rectangle jget width] [$rectangle jget height]
            }
        }
        set imagePersistanceUtil [::ImagePersistanceUtil::getInstance]
        if {[expr {$NUMBER_OF_IMAGES > 1}]} {
            $imagePersistanceUtil saveWithImageIO [jstr $filePathStringBuffer1] [[$bufferedImageCacheables get 1] getBufferedImage]
        }
        $imagePersistanceUtil saveWithImageIO [jstr $filePathStringBuffer2] [[$bufferedImageCacheables get 0] getBufferedImage]
        if {[expr {$NUMBER_OF_IMAGES > 2}]} {
            $imagePersistanceUtil saveWithImageIO [jstr $filePathStringBuffer3] [[$bufferedImageCacheables get 2] getBufferedImage]
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput} ::MotionRectanglesImageInputOutput {::ImageIOInterface}

namespace eval ::MotionRectanglesImageInputOutput {
}


