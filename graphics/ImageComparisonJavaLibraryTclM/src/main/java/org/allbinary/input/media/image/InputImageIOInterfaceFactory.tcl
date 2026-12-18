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
# package org.allbinary.input.media.image

if {[info object isa class ::InputImageIOInterfaceFactory]} {
    oo::define ::InputImageIOInterfaceFactory superclass ::JObject
} else {
oo::class create ::InputImageIOInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::InputImageIOInterfaceFactory {
    method initDefaults_InputImageIOInterfaceFactory {} {
    }
    method initFields_InputImageIOInterfaceFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.media.image.InputImageIOInterfaceFactory} ::InputImageIOInterfaceFactory

namespace eval ::InputImageIOInterfaceFactory {
    proc getInstance {imageType} {
        if {[expr {$imageType eq [::InputImageType::staticGet_CAPTURE]}]} {
            return [::CapturedImageInputOutput new]
        } elseif {[expr {$imageType eq [::InputImageType::staticGet_COMPARISON]}]} {
            return [::ComparisonImageInputOutput new]
        } elseif {[expr {$imageType eq [::InputImageType::staticGet_MOTION]}]} {
            return [::MotionRectanglesImageInputOutput new]
        } else {
            ::error [jexception Exception [string cat "No ImageIOInterface for: " [jstr $imageType]]]
        }
    }
}


