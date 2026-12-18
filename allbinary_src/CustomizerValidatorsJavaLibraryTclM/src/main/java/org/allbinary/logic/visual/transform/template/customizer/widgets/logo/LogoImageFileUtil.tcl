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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

if {[info object isa class ::LogoImageFileUtil]} {
    oo::define ::LogoImageFileUtil superclass ::JObject
} else {
oo::class create ::LogoImageFileUtil {
    superclass ::JObject
}
}

oo::define ::LogoImageFileUtil {
    method initDefaults_LogoImageFileUtil {} {
        my variable directory fileName imageFileAbPath
        set directory {}
        set fileName {}
        set imageFileAbPath {}
    }
    method initFields_LogoImageFileUtil {} {
        my jset directory [::Directory::getInstance]
        
        
        return
    }
    
    constructor {imageAbPath imageFile} {
        my initDefaults_LogoImageFileUtil
        next
        my initFields_LogoImageFileUtil
        my jset fileName $imageFile
        my jset imageFileAbPath $imageAbPath
    }
    

    method saveFiles {fileItem} {
        my variable fileName imageFileAbPath
        if {[expr {$fileName eq {}}]} {
            ::error [jexception Exception "Image File Name Was Null"]
        }
        if {[expr {![[my jget directory] create $imageFileAbPath]}]} {
            ::error [jexception Exception "Unable to save file to non creatable directory"]
        }
        set originalImageFile [::AbFile::createAbFile [string cat [jstr $imageFileAbPath] $fileName]]
        $originalImageFile createNewFile
        [::FileUtil::getInstance] write [::ByteArrayInputStream new [$fileItem get]] $originalImageFile
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil} ::LogoImageFileUtil

namespace eval ::LogoImageFileUtil {
}


