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
# package org.allbinary.image.opengles

if {[info object isa class ::OpenGLESImageDraw]} {
    oo::define ::OpenGLESImageDraw superclass ::JObject
} else {
oo::class create ::OpenGLESImageDraw {
    superclass ::JObject
}
}

oo::define ::OpenGLESImageDraw {
    method initDefaults_OpenGLESImageDraw {} {
    }
    method initFields_OpenGLESImageDraw {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLESImageDraw
        next
        my initFields_OpenGLESImageDraw
    }
    
    

    method drawRegion {gl viewHeight x_src y_src width height x y z} {
    }
    

    method draw {gl x y z} {
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESImageDraw} ::OpenGLESImageDraw

namespace eval ::OpenGLESImageDraw {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLESImageDraw new]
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
        return [::OpenGLESImageDraw::staticGet_instance]
    }
}


