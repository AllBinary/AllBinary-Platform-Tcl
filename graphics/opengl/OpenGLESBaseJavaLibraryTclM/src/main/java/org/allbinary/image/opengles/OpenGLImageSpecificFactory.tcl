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
# package org.allbinary.image.opengles

if {[info object isa class ::OpenGLImageSpecificFactory]} {
    oo::define ::OpenGLImageSpecificFactory superclass ::JObject
} else {
oo::class create ::OpenGLImageSpecificFactory {
    superclass ::JObject
}
}

oo::define ::OpenGLImageSpecificFactory {
    method initDefaults_OpenGLImageSpecificFactory {} {
        my variable imageFactory updating
        set imageFactory {}
        set updating false
    }
    method initFields_OpenGLImageSpecificFactory {} {
        my jset imageFactory [::OpenGLImageFactory::staticGet_NULL_OPENGL_IMAGE_FACTORY]
        my jset updating false
        return
    }

    constructor {} {
        my initDefaults_OpenGLImageSpecificFactory
        next
        my initFields_OpenGLImageSpecificFactory
    }
    
    

    method setImageFactory {imageFactory} {
        my jset imageFactory $imageFactory
        ::PreLogUtil::put [jstr [[[::StringMaker new] append "Selected Image Factory: "] append [[::StringUtil::getInstance] toString1 [my jget imageFactory]]]] [self] "setImageFactory"
    }
    

    method getImageFactory {} {
        return [my jget imageFactory]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLImageSpecificFactory} ::OpenGLImageSpecificFactory

namespace eval ::OpenGLImageSpecificFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLImageSpecificFactory new]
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
        return [::OpenGLImageSpecificFactory::staticGet_instance]
    }
}


