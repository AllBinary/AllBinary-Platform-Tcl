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
# package org.allbinary.input.automation.module.generic.constraints
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MotionRectangleConstraints}

if {[info object isa class ::NoMotionRectangleConstraints]} {
    oo::define ::NoMotionRectangleConstraints superclass ::MotionRectangleConstraints
} else {
oo::class create ::NoMotionRectangleConstraints {
    superclass ::MotionRectangleConstraints
}
}

oo::define ::NoMotionRectangleConstraints {
    method initDefaults_NoMotionRectangleConstraints {} {
    }
    method initFields_NoMotionRectangleConstraints {} {
        return
    }
    
    constructor {} {
        next
        my setMinDimension [::Dimension new 0 0]
        my setMinArea 0
        my setMaxDimension [::Dimension new [::Integer::staticGet_MAX_VALUE] [::Integer::staticGet_MAX_VALUE]]
        my setMaxMotionRectangles [::Integer::staticGet_MAX_VALUE]
    }
    

    method isValid {frame bufferedImage rectangle} {
        return true
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints} ::NoMotionRectangleConstraints

namespace eval ::NoMotionRectangleConstraints {
}


