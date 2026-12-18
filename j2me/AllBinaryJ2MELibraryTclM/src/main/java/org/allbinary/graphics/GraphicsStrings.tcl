# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::GraphicsStrings]} {
    oo::define ::GraphicsStrings superclass ::JObject
} else {
oo::class create ::GraphicsStrings {
    superclass ::JObject
}
}

oo::define ::GraphicsStrings {
    method initDefaults_GraphicsStrings {} {
        my variable ANIMATION ANGLE MOVEMENT_ANGLE ROTATION OPACITY HTML WIDTH HEIGHT
        set ANIMATION {}
        set ANGLE {}
        set MOVEMENT_ANGLE {}
        set ROTATION {}
        set OPACITY {}
        set HTML {}
        set WIDTH {}
        set HEIGHT {}
    }
    method initFields_GraphicsStrings {} {
        my jset ANIMATION "animation"
        my jset ANGLE "angle"
        my jset MOVEMENT_ANGLE "movement_angle"
        my jset ROTATION "rotation"
        my jset OPACITY "opacity"
        my jset HTML "HTML"
        my jset WIDTH "width"
        my jset HEIGHT "height"
        return
    }

    constructor {} {
        my initDefaults_GraphicsStrings
        next
        my initFields_GraphicsStrings
    }
    
}
jregisterclass {org.allbinary.graphics.GraphicsStrings} ::GraphicsStrings

namespace eval ::GraphicsStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GraphicsStrings new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::GraphicsStrings::staticGet_instance]
    }
}


