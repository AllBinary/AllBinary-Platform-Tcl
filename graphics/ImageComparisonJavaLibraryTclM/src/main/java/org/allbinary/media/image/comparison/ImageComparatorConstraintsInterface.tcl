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

if {[info object isa class ::ImageComparatorConstraintsInterface]} {
    oo::define ::ImageComparatorConstraintsInterface superclass ::JObject
} else {
oo::class create ::ImageComparatorConstraintsInterface {
    superclass ::JObject
}
}

oo::define ::ImageComparatorConstraintsInterface {
    method initDefaults_ImageComparatorConstraintsInterface {} {
    }
    method initFields_ImageComparatorConstraintsInterface {} {
        return
    }
    

    method getMaxNonMatchingPixelDeltas {} {
        ::error [jexception AbstractMethodError getMaxNonMatchingPixelDeltas]
    }
    
    method isCollisionWithAvoidRectangles {args} {
        if {[llength $args] == 1 && [joverload $args {Rectangle}]} {
            lassign $args rectangle
        ::error [jexception AbstractMethodError isCollisionWithAvoidRectangles]
            return
        }
        if {[llength $args] == 1 && [joverload $args {GPoint}]} {
            lassign $args point
        ::error [jexception AbstractMethodError isCollisionWithAvoidRectangles]
            return
        }
        return [next {*}$args]
    }
    
    

    method isColorAllowed {frame point color} {
        ::error [jexception AbstractMethodError isColorAllowed]
    }
    

    method isImageValid {bufferedImage} {
        ::error [jexception AbstractMethodError isImageValid]
    }
    

    method isFrameAllowed {frame} {
        ::error [jexception AbstractMethodError isFrameAllowed]
    }
}
jregisterclass {org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface} ::ImageComparatorConstraintsInterface

namespace eval ::ImageComparatorConstraintsInterface {
}


