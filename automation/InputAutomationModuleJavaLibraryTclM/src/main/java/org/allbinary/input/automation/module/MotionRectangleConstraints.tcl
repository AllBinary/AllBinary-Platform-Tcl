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
# package org.allbinary.input.automation.module

if {[info object isa class ::MotionRectangleConstraints]} {
    oo::define ::MotionRectangleConstraints superclass ::JObject
} else {
oo::class create ::MotionRectangleConstraints {
    superclass ::JObject
}
}

oo::define ::MotionRectangleConstraints {
    method initDefaults_MotionRectangleConstraints {} {
        my variable minDimension maxDimension maxMotionRectangles minArea
        set minDimension {}
        set maxDimension {}
        set maxMotionRectangles 0
        set minArea 0
    }
    method initFields_MotionRectangleConstraints {} {
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_MotionRectangleConstraints
        next
    }
    

    method getMinDimension {} {
        return [my jget minDimension]
    }
    

    method getMaxDimension {} {
        return [my jget maxDimension]
    }
    

    method isTooSmall {rectangle} {
        if {[expr {[expr {[$rectangle jget width] < [[my getMinDimension] jget width]}] || [expr {[$rectangle jget height] < [[my getMinDimension] jget height]}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isAreaTooSmall {rectangle} {
        if {[expr {[jint [expr {[$rectangle jget width] * [$rectangle jget height]}]] < [my getMinArea]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isTooBig {rectangle} {
        if {[expr {[expr {[$rectangle jget width] > [[my getMaxDimension] jget width]}] || [expr {[$rectangle jget height] > [[my getMaxDimension] jget height]}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isValid {frame bufferedImage rectangle} {
        ::error [jexception RuntimeException {}]
    }
    

    method setMinDimension {minDimension} {
        my jset minDimension $minDimension
    }
    

    method setMaxDimension {maxDimension} {
        my jset maxDimension $maxDimension
    }
    

    method getMaxMotionRectangles {} {
        return [my jget maxMotionRectangles]
    }
    

    method setMaxMotionRectangles {maxMotionRectangles} {
        my jset maxMotionRectangles $maxMotionRectangles
    }
    

    method getMinArea {} {
        return [my jget minArea]
    }
    

    method setMinArea {minArea} {
        my jset minArea $minArea
    }
}
jregisterclass {org.allbinary.input.automation.module.MotionRectangleConstraints} ::MotionRectangleConstraints {::MotionRectangleConstraintsInterface}

namespace eval ::MotionRectangleConstraints {
}


