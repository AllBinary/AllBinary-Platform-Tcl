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
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLVUtilBase]} {
    oo::define ::OpenGLVUtilBase superclass ::JObject
} else {
oo::class create ::OpenGLVUtilBase {
    superclass ::JObject
}
}

oo::define ::OpenGLVUtilBase {
    method initDefaults_OpenGLVUtilBase {} {
    }
    method initFields_OpenGLVUtilBase {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLVUtilBase
        next
        my initFields_OpenGLVUtilBase
    }
    

    method glTexEnvix {gl target pname param} {
    }
    

    method glTexParameterix {gl target pname param} {
    }
    

    method glGenerateMipmap {gl textureId target generateMipMap} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLVUtilBase} ::OpenGLVUtilBase

namespace eval ::OpenGLVUtilBase {
}


