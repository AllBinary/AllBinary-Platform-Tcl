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

if {[info object isa class ::ImageComparisonResultFrameCacheable]} {
    oo::define ::ImageComparisonResultFrameCacheable superclass ::JObject
} else {
oo::class create ::ImageComparisonResultFrameCacheable {
    superclass ::JObject
}
}

oo::define ::ImageComparisonResultFrameCacheable {
    method initDefaults_ImageComparisonResultFrameCacheable {} {
        my variable frame imageComparisonResult
        set frame {}
        set imageComparisonResult {}
    }
    method initFields_ImageComparisonResultFrameCacheable {} {
        
        
        return
    }
    
    constructor {imageComparisonResult frame} {
        my initDefaults_ImageComparisonResultFrameCacheable
        next
        my setImageComparisonResult $imageComparisonResult
        my jset frame $frame
    }
    

    method getKey {} {
        return [my jget frame]
    }
    

    method getFrame {} {
        return [my jget frame]
    }
    

    method setFrame {frame} {
        my jset frame $frame
    }
    

    method getImageComparisonResult {} {
        return [my jget imageComparisonResult]
    }
    

    method setImageComparisonResult {imageComparisonResult} {
        my jset imageComparisonResult $imageComparisonResult
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append " Frame: "
        $stringBuffer appendlong [my getFrame]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable} ::ImageComparisonResultFrameCacheable {::CacheableInterface}

namespace eval ::ImageComparisonResultFrameCacheable {
}


