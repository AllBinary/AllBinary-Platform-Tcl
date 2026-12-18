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
# package org.allbinary.media.image.cache

if {[info object isa class ::BufferedImageCacheable]} {
    oo::define ::BufferedImageCacheable superclass ::JObject
} else {
oo::class create ::BufferedImageCacheable {
    superclass ::JObject
}
}

oo::define ::BufferedImageCacheable {
    method initDefaults_BufferedImageCacheable {} {
        my variable key bufferedImage
        set key {}
        set bufferedImage {}
    }
    method initFields_BufferedImageCacheable {} {
        
        
        return
    }
    
    constructor {key} {
        my initDefaults_BufferedImageCacheable
        next
        my jset key $key
        my setBufferedImage [::BufferedImage new [$key getWidth] [$key getHeight] [$key getType]]
    }
    

    method getKey {} {
        return [my jget key]
    }
    

    method getBufferedImage {} {
        return [my jget bufferedImage]
    }
    

    method setBufferedImage {bufferedImage} {
        my jset bufferedImage $bufferedImage
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append " "
        $stringBuffer append [jstr [my getKey]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.cache.BufferedImageCacheable} ::BufferedImageCacheable {::CacheableInterface}

namespace eval ::BufferedImageCacheable {
}


