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
# package org.allbinary.vector

if {[info object isa class ::VectorInfo]} {
    oo::define ::VectorInfo superclass ::JObject
} else {
oo::class create ::VectorInfo {
    superclass ::JObject
}
}

oo::define ::VectorInfo {
    method initDefaults_VectorInfo {} {
        my variable width height points totalFrames
        set width 0
        set height 0
        set points {}
        set totalFrames 0
    }
    method initFields_VectorInfo {} {
        
        
        
        
        return
    }
    
    constructor {width height points totalFrames} {
        my initDefaults_VectorInfo
        next
        my jset width $width
        my jset height $height
        my jset points $points
        my jset totalFrames $totalFrames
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
    

    method getPoints {} {
        return [my jget points]
    }
    

    method setPoints {points} {
        my jset points $points
    }
    

    method getTotalFrames {} {
        return [my jget totalFrames]
    }
    

    method setTotalFrames {totalFrames} {
        my jset totalFrames $totalFrames
    }
}
jregisterclass {org.allbinary.vector.VectorInfo} ::VectorInfo

namespace eval ::VectorInfo {
}


