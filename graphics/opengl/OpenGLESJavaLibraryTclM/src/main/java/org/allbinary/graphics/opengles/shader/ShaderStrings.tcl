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

if {[info object isa class ::ShaderStrings]} {
    oo::define ::ShaderStrings superclass ::JObject
} else {
oo::class create ::ShaderStrings {
    superclass ::JObject
}
}

oo::define ::ShaderStrings {
    method initDefaults_ShaderStrings {} {
        my variable NO_PROGRAM_HANDLE UNIFORM_BLOCK_HANDLE UNIFORM_HANDLE UNIFORM_ATTRIBUTE_HANDLE
        set NO_PROGRAM_HANDLE {}
        set UNIFORM_BLOCK_HANDLE {}
        set UNIFORM_HANDLE {}
        set UNIFORM_ATTRIBUTE_HANDLE {}
    }
    method initFields_ShaderStrings {} {
        my jset NO_PROGRAM_HANDLE "No program handle"
        my jset UNIFORM_BLOCK_HANDLE "Uniform Block Handle: "
        my jset UNIFORM_HANDLE "Uniform Handle: "
        my jset UNIFORM_ATTRIBUTE_HANDLE "Uniform Attribute Handle: "
        return
    }

    constructor {} {
        my initDefaults_ShaderStrings
        next
        my initFields_ShaderStrings
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.shader.ShaderStrings} ::ShaderStrings

namespace eval ::ShaderStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ShaderStrings new]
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
        return [::ShaderStrings::staticGet_instance]
    }
}


