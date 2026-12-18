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

if {[info object isa class ::ImageStrings]} {
    oo::define ::ImageStrings superclass ::JObject
} else {
oo::class create ::ImageStrings {
    superclass ::JObject
}
}

oo::define ::ImageStrings {
    method initDefaults_ImageStrings {} {
        my variable PNG PNG_EXTENSION
        set PNG {}
        set PNG_EXTENSION {}
    }
    method initFields_ImageStrings {} {
        my jset PNG "PNG"
        my jset PNG_EXTENSION ".png"
        return
    }

    constructor {} {
        my initDefaults_ImageStrings
        next
        my initFields_ImageStrings
    }
    
}
jregisterclass {org.allbinary.media.image.ImageStrings} ::ImageStrings

namespace eval ::ImageStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageStrings new]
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
        return [::ImageStrings::staticGet_instance]
    }
}


