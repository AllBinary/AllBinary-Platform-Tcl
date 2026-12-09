# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image

if {[info object isa class ::ImageSwtUtil]} {
    oo::define ::ImageSwtUtil superclass ::JObject
} else {
oo::class create ::ImageSwtUtil {
    superclass ::JObject
}
}

oo::define ::ImageSwtUtil {
    method initDefaults_ImageSwtUtil {} {
    }
    method initFields_ImageSwtUtil {} {
        return
    }

    constructor {} {
        my initDefaults_ImageSwtUtil
        next
        my initFields_ImageSwtUtil
    }
    
}
jregisterclass {org.allbinary.media.image.ImageSwtUtil} ::ImageSwtUtil

namespace eval ::ImageSwtUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageSwtUtil new]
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
        return [::ImageSwtUtil::staticGet_instance]
    }
}


