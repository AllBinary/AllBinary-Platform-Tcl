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
# package org.allbinary.media.image.comparison.pixel

if {[info object isa class ::PixelDelta]} {
    oo::define ::PixelDelta superclass ::JObject
} else {
oo::class create ::PixelDelta {
    superclass ::JObject
}
}

oo::define ::PixelDelta {
    method initDefaults_PixelDelta {} {
        my variable point colorDelta key
        set point {}
        set colorDelta {}
        set key {}
    }
    method initFields_PixelDelta {} {
        
        
        
        return
    }
    
    constructor {point colorDelta} {
        my initDefaults_PixelDelta
        next
        my setPoint $point
        my setColorDelta $colorDelta
        my jset key [::PixelDelta::getKey [my getPoint] [my getColorDelta]]
    }
    

    method getKey {} {
        return [my jget key]
    }
    
    

    method getPoint {} {
        return [my jget point]
    }
    

    method setPoint {point} {
        my jset point $point
    }
    

    method getColorDelta {} {
        return [my jget colorDelta]
    }
    

    method setColorDelta {colorDelta} {
        my jset colorDelta $colorDelta
    }
    

    method toString {} {
        return [jstr [[[[[::StringMaker new] append "PixelDelta: Point: "] append [jstr [my jget point]]] append [[::CommonSeps::getInstance] jget SPACE]] append [jstr [my jget colorDelta]]]]
    }
}
jregisterclass {org.allbinary.media.image.comparison.pixel.PixelDelta} ::PixelDelta {::CacheableInterface}

namespace eval ::PixelDelta {
    proc getKey {point colorDelta} {
        return [jstr [[[[::StringMaker new] appendint [[::TsUtil::getInstance] hashCode1 $point]] append [[::CommonSeps::getInstance] jget UNDERSCORE]] append [jstr [$colorDelta getKey]]]]
    }
}


