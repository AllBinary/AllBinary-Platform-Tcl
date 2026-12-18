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
# package org.allbinary.graphics.opengles.shader

if {[info object isa class ::Shader]} {
    oo::define ::Shader superclass ::JObject
} else {
oo::class create ::Shader {
    superclass ::JObject
}
}

oo::define ::Shader {
    method initDefaults_Shader {} {
        my variable shaderName shaderStringList shaderAsString shaderHandle
        set shaderName {}
        set shaderStringList {}
        set shaderAsString {}
        set shaderHandle 0
    }
    method initFields_Shader {} {
        my jset shaderName [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset shaderStringList [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        my jset shaderAsString [[::StringUtil::getInstance] jget EMPTY_STRING]
        
        return
    }

    constructor {} {
        my initDefaults_Shader
        next
        my initFields_Shader
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.Shader} ::Shader

namespace eval ::Shader {
}


