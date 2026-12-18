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
# package org.allbinary.media.image.comparison.color

if {[info object isa class ::ColorDelta]} {
    oo::define ::ColorDelta superclass ::JObject
} else {
oo::class create ::ColorDelta {
    superclass ::JObject
}
}

oo::define ::ColorDelta {
    method initDefaults_ColorDelta {} {
        my variable rgb1 rgb2 key
        set rgb1 0
        set rgb2 0
        set key {}
    }
    method initFields_ColorDelta {} {
        
        
        
        return
    }
    
    constructor {rgb1 rgb2} {
        my initDefaults_ColorDelta
        next
        my setRgb1 $rgb1
        my setRgb2 $rgb2
        my jset key [::ColorDelta::getKey $rgb1 $rgb2]
    }
    

    method getKey {} {
        return [my jget key]
    }
    
    

    method getRgb1 {} {
        return [my jget rgb1]
    }
    

    method setRgb1 {rgb1} {
        my jset rgb1 $rgb1
    }
    

    method getRgb2 {} {
        return [my jget rgb2]
    }
    

    method setRgb2 {rgb2} {
        my jset rgb2 $rgb2
    }
    

    method toString {} {
        return [jstr [[[[[[[::StringMaker new] append "ColorDelta: "] append [[::StringUtil::getInstance] toString1 [my getKey]]] append " RGB1: "] appendint [my getRgb1]] append " RGB2: "] appendint [my getRgb2]]]
    }
}
jregisterclass {org.allbinary.media.image.comparison.color.ColorDelta} ::ColorDelta {::CacheableInterface}

namespace eval ::ColorDelta {
    proc getKey {rgb1 rgb2} {
        return [jstr [[[[::StringMaker new] append [jstr $rgb1]] append [[::CommonSeps::getInstance] jget UNDERSCORE]] append [jstr $rgb2]]]
    }
}


