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
# package org.allbinary.media.image.io

if {[info object isa class ::IIOImageCacheable]} {
    oo::define ::IIOImageCacheable superclass ::JObject
} else {
oo::class create ::IIOImageCacheable {
    superclass ::JObject
}
}

oo::define ::IIOImageCacheable {
    method initDefaults_IIOImageCacheable {} {
        my variable key iioImage
        set key {}
        set iioImage {}
    }
    method initFields_IIOImageCacheable {} {
        
        
        return
    }
    
    constructor {key} {
        my initDefaults_IIOImageCacheable
        next
        my jset key $key
    }
    

    method getKey {} {
        return [my jget key]
    }
    

    method setBufferedImage {bufferedImage} {
        my setIioImage [::IIOImage new $bufferedImage {} {}]
    }
    

    method getIioImage {} {
        return [my jget iioImage]
    }
    

    method setIioImage {iioImage} {
        my jset iioImage $iioImage
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append " Reusable IIOImage"
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.io.IIOImageCacheable} ::IIOImageCacheable {::CacheableInterface}

namespace eval ::IIOImageCacheable {
}


