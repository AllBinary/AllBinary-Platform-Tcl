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

if {[info object isa class ::ShaderManagerFactory]} {
    oo::define ::ShaderManagerFactory superclass ::JObject
} else {
oo::class create ::ShaderManagerFactory {
    superclass ::JObject
}
}

oo::define ::ShaderManagerFactory {
    method initDefaults_ShaderManagerFactory {} {
    }
    method initFields_ShaderManagerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_ShaderManagerFactory
        next
        my initFields_ShaderManagerFactory
    }
    
    

    method create {} {
        return [::ShaderManager::getInstance]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.ShaderManagerFactory} ::ShaderManagerFactory

namespace eval ::ShaderManagerFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ShaderManagerFactory new]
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
        return [::ShaderManagerFactory::staticGet_instance]
    }
}


