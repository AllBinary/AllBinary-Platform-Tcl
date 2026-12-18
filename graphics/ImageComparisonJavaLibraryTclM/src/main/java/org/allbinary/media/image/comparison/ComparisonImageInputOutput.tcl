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

if {[info object isa class ::ComparisonImageInputOutput]} {
    oo::define ::ComparisonImageInputOutput superclass ::JObject
} else {
oo::class create ::ComparisonImageInputOutput {
    superclass ::JObject
}
}

oo::define ::ComparisonImageInputOutput {
    method initDefaults_ComparisonImageInputOutput {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ComparisonImageInputOutput {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_ComparisonImageInputOutput
        next
        my initFields_ComparisonImageInputOutput
    }
    
    method save {args} {
        if {[llength $args] == 1} {
            lassign $args frame
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        if {[expr {$frame > 0}]} {
            set imageComparisonResultFrameCacheable [[::ImageComparisonResultCacheSingleton::getInstance] get $frame]
            if {[expr {$imageComparisonResultFrameCacheable ne {}}]} {
                set imageComparisonResult [$imageComparisonResultFrameCacheable getImageComparisonResult]
                my save $imageComparisonResult [$imageComparisonResultFrameCacheable getFrame]
            } else {
                $logUtil putF [string cat "Comparison Results Not Available for Output: " [jstr $frame]] [self] [$commonStrings jget SAVE]
            }
        } else {
            $logUtil putF [string cat "No Comparison Results: for first frame: " [jstr $frame]] [self] [$commonStrings jget SAVE]
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args imageComparisonResult frame
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        set filePathStringBuffer [::StringMaker new]
        $filePathStringBuffer append [::ImageOutputData::staticGet_SAVE_PATH]
        $filePathStringBuffer append [::LongUtil::fillIn [jstr $frame]]
        $filePathStringBuffer append [::ComparisonImageInputOutput::staticGet_ROOT_NAME]
        set filePathStringBuffer1 [::StringMaker new]
        $filePathStringBuffer1 append [jstr $filePathStringBuffer]
        $filePathStringBuffer1 append "_1"
        $filePathStringBuffer1 append [[[::MediaDataFactory::getInstance] jget JPG] getExtension]
        set filePath1 [jstr $filePathStringBuffer1]
        set filePathStringBuffer2 [::StringMaker new]
        $filePathStringBuffer2 append [jstr $filePathStringBuffer]
        $filePathStringBuffer2 append "_2"
        $filePathStringBuffer2 append [[[::MediaDataFactory::getInstance] jget JPG] getExtension]
        set filePath2 [jstr $filePathStringBuffer2]
        set bufferedImageCacheables [::ChangedPixelsUtil::generateBufferedImageChacheables $imageComparisonResult]
        $logUtil putF [string cat "Comparison Image File Path 1: " $filePath1] [self] [$commonStrings jget SAVE]
        $logUtil putF [string cat "Comparison Image File Path 2: " $filePath2] [self] [$commonStrings jget SAVE]
        set bufferedImageArray [jarray 2 {} {ClassOrInterfaceType}]
        $bufferedImageArray set 0 [[$bufferedImageCacheables get 0] getBufferedImage]
        $bufferedImageArray set 1 [[$bufferedImageCacheables get 1] getBufferedImage]
        set imagePersistanceUtil [::ImagePersistanceUtil::getInstance]
        $imagePersistanceUtil saveWithImageIO $filePath1 [$bufferedImageArray get 0]
        $imagePersistanceUtil saveWithImageIO $filePath2 [$bufferedImageArray get 1]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.media.image.comparison.ComparisonImageInputOutput} ::ComparisonImageInputOutput {::ImageIOInterface}

namespace eval ::ComparisonImageInputOutput {
    variable ROOT_NAMEValue {}
    variable ROOT_NAMESet 0
    proc staticGet_ROOT_NAME {} {
        variable ROOT_NAMEValue
        variable ROOT_NAMESet
        if {!$ROOT_NAMESet} {
            set ROOT_NAMESet 1
            set ROOT_NAMEValue "_Changed_"
        }
        return $ROOT_NAMEValue
    }
    proc staticSet_ROOT_NAME {value} {
        variable ROOT_NAMEValue
        variable ROOT_NAMESet
        set ROOT_NAMESet 1
        set ROOT_NAMEValue $value
    }
}


