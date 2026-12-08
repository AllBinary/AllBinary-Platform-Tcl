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
# package org.allbinary.graphics

if {[info object isa class ::Rectangle]} {
    oo::define ::Rectangle superclass ::JObject
} else {
oo::class create ::Rectangle {
    superclass ::JObject
}
}

oo::define ::Rectangle {
    method initDefaults_Rectangle {} {
        my jset point {}
        my jset width 0
        my jset height 0
    }
    method initFields_Rectangle {} {
        
        
        
        return
    }
    
    constructor {point width height} {
        my initDefaults_Rectangle
        next
        my initFields_Rectangle
        my jset point $point
        my jset width $width
        my jset height $height
    }
    

    method getPoint {} {
        return [my jget point]
    }
    

    method setPoint {point} {
        my jset point $point
    }
    

    method getMaxX {} {
        return [jint [expr {[[my jget point] getX] + [my jget width]}]]
    }
    

    method getMaxY {} {
        return [jint [expr {[[my jget point] getY] + [my jget height]}]]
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
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jstr [my getPoint]]
        $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $stringBuffer append [[::CommonLabels::getInstance] jget WIDTH_LABEL]
        $stringBuffer appendint [my getWidth]
        $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $stringBuffer append [[::CommonLabels::getInstance] jget HEIGHT_LABEL]
        $stringBuffer appendint [my getHeight]
        $stringBuffer append " MaxX: "
        $stringBuffer appendint [my getMaxX]
        $stringBuffer append " MaxY: "
        $stringBuffer appendint [my getMaxY]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.graphics.Rectangle} ::Rectangle

namespace eval ::Rectangle {
}


