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

if {[info object isa class ::LoadedShaderManager]} {
    oo::define ::LoadedShaderManager superclass ::JObject
} else {
oo::class create ::LoadedShaderManager {
    superclass ::JObject
}
}

oo::define ::LoadedShaderManager {
    method initDefaults_LoadedShaderManager {} {
    }
    method initFields_LoadedShaderManager {} {
        return
    }

    constructor {} {
        my initDefaults_LoadedShaderManager
        next
        my initFields_LoadedShaderManager
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.shader.LoadedShaderManager} ::LoadedShaderManager

namespace eval ::LoadedShaderManager {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ShaderManager new [expr {-1}] [expr {-1}]]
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
        return [::LoadedShaderManager::staticGet_instance]
    }
}


