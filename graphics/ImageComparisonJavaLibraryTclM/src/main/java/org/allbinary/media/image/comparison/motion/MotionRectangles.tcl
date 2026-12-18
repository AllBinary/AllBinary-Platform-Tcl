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
# package org.allbinary.media.image.comparison.motion

if {[info object isa class ::MotionRectangles]} {
    oo::define ::MotionRectangles superclass ::JObject
} else {
oo::class create ::MotionRectangles {
    superclass ::JObject
}
}

oo::define ::MotionRectangles {
    method initDefaults_MotionRectangles {} {
        my variable name rectangleVector imageComparisonResult MAX_PIXEL_DISTANCE_THRESHOLD
        set name {}
        set rectangleVector {}
        set imageComparisonResult {}
        set MAX_PIXEL_DISTANCE_THRESHOLD 0
    }
    method initFields_MotionRectangles {} {
        
        
        
        my jset MAX_PIXEL_DISTANCE_THRESHOLD 2
        return
    }
    
    constructor {name imageComparisonResult} {
        my initDefaults_MotionRectangles
        next
        my initFields_MotionRectangles
        my jset name $name
        my setImageComparisonResult $imageComparisonResult
        my setVector [::BasicArrayListD new]
    }
    

    method getVector {} {
        return [my jget rectangleVector]
    }
    

    method setVector {rectangleVector} {
        my jset rectangleVector $rectangleVector
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getImageComparisonResult {} {
        return [my jget imageComparisonResult]
    }
    

    method setImageComparisonResult {imageComparisonResult} {
        my jset imageComparisonResult $imageComparisonResult
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectangles} ::MotionRectangles

namespace eval ::MotionRectangles {
}


