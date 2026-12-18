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

if {[info object isa class ::OpenGLESImageProcessor]} {
    oo::define ::OpenGLESImageProcessor superclass ::JObject
} else {
oo::class create ::OpenGLESImageProcessor {
    superclass ::JObject
}
}

oo::define ::OpenGLESImageProcessor {
    method initDefaults_OpenGLESImageProcessor {} {
    }
    method initFields_OpenGLESImageProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method translate {gl translateX translateY} {
        $gl glTranslatef $translateX $translateY 0
    }
    

    method rotate {gl angle} {
        $gl glRotatef [expr {-$angle}] 0 0 1
    }
    

    method scale {gl scaleX scaleY} {
        $gl glScalef $scaleX $scaleY 1
    }
    

    method colorMask {gl red green blue alpha} {
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESImageProcessor} ::OpenGLESImageProcessor

namespace eval ::OpenGLESImageProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLESImageProcessor new]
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
        return [::OpenGLESImageProcessor::staticGet_instance]
    }
}


