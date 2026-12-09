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
# package javax.microedition.lcdui
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlatformImage}

#PlatformNullImageJavaLibrary
if {[info object isa class ::PreLoadPlatformImage]} {
    oo::define ::PreLoadPlatformImage superclass ::PlatformImage
} else {
oo::class create ::PreLoadPlatformImage {
    superclass ::PlatformImage
}
}

oo::define ::PreLoadPlatformImage {
    method initDefaults_PreLoadPlatformImage {} {
    }
    method initFields_PreLoadPlatformImage {} {
        return
    }

    constructor {} {
        my initDefaults_PreLoadPlatformImage
        next
        my initFields_PreLoadPlatformImage
    }
    
}
jregisterclass {javax.microedition.lcdui.PreLoadPlatformImage} ::PreLoadPlatformImage

namespace eval ::PreLoadPlatformImage {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PreLoadPlatformImage new]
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
        return [::PreLoadPlatformImage::staticGet_instance]
    }
}


