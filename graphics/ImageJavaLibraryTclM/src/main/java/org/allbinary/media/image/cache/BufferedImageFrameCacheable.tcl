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

if {[info object isa class ::BufferedImageFrameCacheable]} {
    oo::define ::BufferedImageFrameCacheable superclass ::JObject
} else {
oo::class create ::BufferedImageFrameCacheable {
    superclass ::JObject
}
}

oo::define ::BufferedImageFrameCacheable {
    method initDefaults_BufferedImageFrameCacheable {} {
        my variable frame bufferedImage
        set frame {}
        set bufferedImage {}
    }
    method initFields_BufferedImageFrameCacheable {} {
        
        
        return
    }
    
    constructor {bufferedImage frame} {
        my initDefaults_BufferedImageFrameCacheable
        next
        my jset frame $frame
        my setBufferedImage $bufferedImage
    }
    

    method getKey {} {
        return [my jget frame]
    }
    

    method getBufferedImage {} {
        return [my jget bufferedImage]
    }
    

    method setBufferedImage {bufferedImage} {
        my jset bufferedImage $bufferedImage
    }
    

    method getFrame {} {
        return [my jget frame]
    }
    

    method setFrame {frame} {
        my jset frame $frame
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append " Frame: "
        $stringBuffer appendlong [my getFrame]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.cache.BufferedImageFrameCacheable} ::BufferedImageFrameCacheable {::CacheableInterface}

namespace eval ::BufferedImageFrameCacheable {
}


