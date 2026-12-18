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

if {[info object isa class ::BufferedImageInfo]} {
    oo::define ::BufferedImageInfo superclass ::JObject
} else {
oo::class create ::BufferedImageInfo {
    superclass ::JObject
}
}

oo::define ::BufferedImageInfo {
    method initDefaults_BufferedImageInfo {} {
        my variable width height type
        set width 0
        set height 0
        set type 0
    }
    method initFields_BufferedImageInfo {} {
        
        
        
        return
    }
    
    constructor {width height type} {
        my initDefaults_BufferedImageInfo
        next
        my jset width $width
        my jset height $height
        my jset type $type
    }
    

    method getWidth {} {
        return [my jget width]
    }
    

    method setWidth {width} {
        my jset width $width
    }
    

    method getHeight {} {
        return [my jget height]
    }
    

    method setHeight {height} {
        my jset height $height
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method setType {type} {
        my jset type $type
    }
    

    method toString {} {
        set commonLabels [::CommonLabels::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "BufferedImageInfo -"
        $stringBuffer append [$commonLabels jget WIDTH_LABEL]
        $stringBuffer appendint [my getWidth]
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [my getHeight]
        $stringBuffer append " Type: "
        $stringBuffer appendint [my getType]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.cache.BufferedImageInfo} ::BufferedImageInfo

namespace eval ::BufferedImageInfo {
}


