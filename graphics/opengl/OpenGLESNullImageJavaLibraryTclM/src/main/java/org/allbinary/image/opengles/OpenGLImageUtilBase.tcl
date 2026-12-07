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
# package org.allbinary.image.opengles

if {[info object isa class ::OpenGLImageUtilBase]} {
    oo::define ::OpenGLImageUtilBase superclass ::JObject
} else {
oo::class create ::OpenGLImageUtilBase {
    superclass ::JObject
}
}

oo::define ::OpenGLImageUtilBase {
    method initDefaults_OpenGLImageUtilBase {} {
    }
    method initFields_OpenGLImageUtilBase {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLImageUtilBase
        next
        my initFields_OpenGLImageUtilBase
    }
    
    method paint {args} {
        if {[llength $args] == 3} {
            lassign $args alphaBitmap originalBitmap index
        ::error [jexception RuntimeException {}]
            return
        }
        if {[llength $args] == 4} {
            lassign $args colorBitmap originalBitmap alpha basicColor
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    
    

    method createImage {name} {
        ::error [jexception RuntimeException {}]
    }
    

    method createImageFromInputStream {inputStream} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLImageUtilBase} ::OpenGLImageUtilBase

namespace eval ::OpenGLImageUtilBase {
}


