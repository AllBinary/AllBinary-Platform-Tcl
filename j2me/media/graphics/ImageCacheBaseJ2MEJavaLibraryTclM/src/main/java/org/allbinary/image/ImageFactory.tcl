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
# package org.allbinary.image

#ImageCacheBaseJavaLibrary - J2ME
if {[info object isa class ::ImageFactory]} {
    oo::define ::ImageFactory superclass ::JObject
} else {
oo::class create ::ImageFactory {
    superclass ::JObject
}
}

oo::define ::ImageFactory {
    method initDefaults_ImageFactory {} {
    }
    method initFields_ImageFactory {} {
        return
    }

    constructor {} {
        my initDefaults_ImageFactory
        next
        my initFields_ImageFactory
    }
    
    

    method createImageUrl {url} {
        return [::Image::createImage $url]
    }
    

    method createImage {caller width height} {
        return [[::MIDPUtil::getInstance] createImageWH $width $height]
    }
    
    method createImageFromInputStream {args} {
        if {[llength $args] == 2} {
            lassign $args key inputStream
        set image [[::MIDPUtil::getInstance] createImageFromInputStream $inputStream]
        return $image
            return
        }
        if {[llength $args] == 1} {
            lassign $args inputStream
        return [[::MIDPUtil::getInstance] createImageFromInputStream $inputStream]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.image.ImageFactory} ::ImageFactory

namespace eval ::ImageFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageFactory new]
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
        return [::ImageFactory::staticGet_instance]
    }
}


