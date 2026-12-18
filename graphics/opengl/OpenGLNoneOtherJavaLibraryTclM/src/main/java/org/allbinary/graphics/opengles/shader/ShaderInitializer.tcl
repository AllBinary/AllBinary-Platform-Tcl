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

if {[info object isa class ::ShaderInitializer]} {
    oo::define ::ShaderInitializer superclass ::JObject
} else {
oo::class create ::ShaderInitializer {
    superclass ::JObject
}
}

oo::define ::ShaderInitializer {
    method initDefaults_ShaderInitializer {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_ShaderInitializer {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_ShaderInitializer
        next
        my initFields_ShaderInitializer
    }
    
    

    method init {gl shader attributeArray} {
        return [expr {-1}]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.ShaderInitializer} ::ShaderInitializer

namespace eval ::ShaderInitializer {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ShaderInitializer new]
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
        return [::ShaderInitializer::staticGet_instance]
    }
}


