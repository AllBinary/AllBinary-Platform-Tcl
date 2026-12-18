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
# package org.allbinary.input.media.image.capture

if {[info object isa class ::CapturedImageInputOutput]} {
    oo::define ::CapturedImageInputOutput superclass ::JObject
} else {
oo::class create ::CapturedImageInputOutput {
    superclass ::JObject
}
}

oo::define ::CapturedImageInputOutput {
    method initDefaults_CapturedImageInputOutput {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CapturedImageInputOutput {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_CapturedImageInputOutput
        next
        my initFields_CapturedImageInputOutput
    }
    
    method save {args} {
        if {[llength $args] == 1} {
            lassign $args frame
        set commonStrings [::CommonStrings::getInstance]
        set capturedBufferedImageCacheable [[::CapturedBufferedImagesCacheSingleton::getInstance] get $frame]
        [my jget logUtil] putF [string cat "Saving: " [jstr $capturedBufferedImageCacheable]] [self] [$commonStrings jget SAVE]
        my save [$capturedBufferedImageCacheable getBufferedImage] $frame
            return
        }
        if {[llength $args] == 2} {
            lassign $args bufferedImage frame
        set commonStrings [::CommonStrings::getInstance]
        set imageUtil [::ImageUtil::getInstance]
        set filePathStringBuffer [::StringMaker new]
        $filePathStringBuffer append [::ImageOutputData::staticGet_SAVE_PATH]
        $filePathStringBuffer append [::LongUtil::fillIn [jstr $frame]]
        $filePathStringBuffer append [[[::MediaDataFactory::getInstance] jget JPG] getExtension]
        set filePath [jstr $filePathStringBuffer]
        [my jget logUtil] putF [string cat [string cat "Image File Path: " $filePath] [$imageUtil toString1 $bufferedImage]] [self] [$commonStrings jget SAVE]
        set imagePersistanceUtil [::ImagePersistanceUtil::getInstance]
        $imagePersistanceUtil saveWithImageIO $filePath $bufferedImage
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.input.media.image.capture.CapturedImageInputOutput} ::CapturedImageInputOutput {::ImageIOInterface}

namespace eval ::CapturedImageInputOutput {
}


