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
# package org.allbinary.device

if {[info object isa class ::LoadTextures]} {
    oo::define ::LoadTextures superclass ::JObject
} else {
oo::class create ::LoadTextures {
    superclass ::JObject
}
}

oo::define ::LoadTextures {
    method initDefaults_LoadTextures {} {
    }
    method initFields_LoadTextures {} {
        return
    }

    constructor {} {
        my initDefaults_LoadTextures
        next
        my initFields_LoadTextures
    }
    

    method load {gl} {
    }
}
jregisterclass {org.allbinary.device.LoadTextures} ::LoadTextures

namespace eval ::LoadTextures {
}


