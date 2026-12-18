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

if {[info object isa class ::MotionRectangleConstraintsInterface]} {
    oo::define ::MotionRectangleConstraintsInterface superclass ::JObject
} else {
oo::class create ::MotionRectangleConstraintsInterface {
    superclass ::JObject
}
}

oo::define ::MotionRectangleConstraintsInterface {
    method initDefaults_MotionRectangleConstraintsInterface {} {
    }
    method initFields_MotionRectangleConstraintsInterface {} {
        return
    }
    

    method getMaxMotionRectangles {} {
        ::error [jexception AbstractMethodError getMaxMotionRectangles]
    }
    

    method getMinDimension {} {
        ::error [jexception AbstractMethodError getMinDimension]
    }
    

    method getMinArea {} {
        ::error [jexception AbstractMethodError getMinArea]
    }
    

    method getMaxDimension {} {
        ::error [jexception AbstractMethodError getMaxDimension]
    }
    

    method isTooSmall {rectangle} {
        ::error [jexception AbstractMethodError isTooSmall]
    }
    

    method isAreaTooSmall {rectangle} {
        ::error [jexception AbstractMethodError isAreaTooSmall]
    }
    

    method isTooBig {rectangle} {
        ::error [jexception AbstractMethodError isTooBig]
    }
    

    method isValid {frame bufferedImage rectangle} {
        ::error [jexception AbstractMethodError isValid]
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface} ::MotionRectangleConstraintsInterface

namespace eval ::MotionRectangleConstraintsInterface {
}


