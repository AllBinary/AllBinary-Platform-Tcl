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

if {[info object isa class ::MotionRectangle]} {
    oo::define ::MotionRectangle superclass ::JObject
} else {
oo::class create ::MotionRectangle {
    superclass ::JObject
}
}

oo::define ::MotionRectangle {
    method initDefaults_MotionRectangle {} {
        my variable rectangle pixelDeltaVector
        set rectangle {}
        set pixelDeltaVector {}
    }
    method initFields_MotionRectangle {} {
        
        
        return
    }
    
    constructor {rectangle} {
        my initDefaults_MotionRectangle
        next
        my setRectangle $rectangle
        my setPixelDeltaVector [::BasicArrayListD new]
    }
    

    method getRectangle {} {
        return [my jget rectangle]
    }
    

    method setRectangle {rectangle} {
        my jset rectangle $rectangle
    }
    

    method getPixelDeltaVector {} {
        return [my jget pixelDeltaVector]
    }
    

    method setPixelDeltaVector {pixelDeltaVector} {
        my jset pixelDeltaVector $pixelDeltaVector
    }
    

    method clone {} {
        set motionRectangle [::MotionRectangle new [[my getRectangle] clone]]
        $motionRectangle setPixelDeltaVector [[my getPixelDeltaVector] clone]
        return $motionRectangle
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectangle} ::MotionRectangle {::Cloneable}

namespace eval ::MotionRectangle {
}


