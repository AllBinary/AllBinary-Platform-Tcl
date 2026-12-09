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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ShaderInitializer}

if {[info object isa class ::SimpleShaderInitializer]} {
    oo::define ::SimpleShaderInitializer superclass ::ShaderInitializer
} else {
oo::class create ::SimpleShaderInitializer {
    superclass ::ShaderInitializer
}
}

oo::define ::SimpleShaderInitializer {
    method initDefaults_SimpleShaderInitializer {} {
    }
    method initFields_SimpleShaderInitializer {} {
        return
    }

    constructor {} {
        my initDefaults_SimpleShaderInitializer
        next
        my initFields_SimpleShaderInitializer
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.shader.SimpleShaderInitializer} ::SimpleShaderInitializer

namespace eval ::SimpleShaderInitializer {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::SimpleShaderInitializer new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::SimpleShaderInitializer::staticGet_instanceC]
    }
}


