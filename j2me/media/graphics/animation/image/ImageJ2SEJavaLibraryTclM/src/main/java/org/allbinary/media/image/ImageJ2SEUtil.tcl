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

if {[info object isa class ::ImageJ2SEUtil]} {
    oo::define ::ImageJ2SEUtil superclass ::JObject
} else {
oo::class create ::ImageJ2SEUtil {
    superclass ::JObject
}
}

oo::define ::ImageJ2SEUtil {
    method initDefaults_ImageJ2SEUtil {} {
        my variable TRANSPARENT_COLOR
        set TRANSPARENT_COLOR {}
    }
    method initFields_ImageJ2SEUtil {} {
        my jset TRANSPARENT_COLOR [::Color new 0 0 0 0]
        return
    }

    constructor {} {
        my initDefaults_ImageJ2SEUtil
        next
        my initFields_ImageJ2SEUtil
    }
    
}
jregisterclass {org.allbinary.media.image.ImageJ2SEUtil} ::ImageJ2SEUtil

namespace eval ::ImageJ2SEUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageJ2SEUtil new]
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
        return [::ImageJ2SEUtil::staticGet_instance]
    }
}


