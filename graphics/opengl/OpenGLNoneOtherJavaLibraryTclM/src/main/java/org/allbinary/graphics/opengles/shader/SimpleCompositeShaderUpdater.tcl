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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CompositeShaderUpdater}

if {[info object isa class ::SimpleCompositeShaderUpdater]} {
    oo::define ::SimpleCompositeShaderUpdater superclass ::CompositeShaderUpdater
} else {
oo::class create ::SimpleCompositeShaderUpdater {
    superclass ::CompositeShaderUpdater
}
}

oo::define ::SimpleCompositeShaderUpdater {
    method initDefaults_SimpleCompositeShaderUpdater {} {
    }
    method initFields_SimpleCompositeShaderUpdater {} {
        return
    }
    
    constructor {uniformBlockArray uniformArray attributeArray attributeHandleArray} {
        my initDefaults_SimpleCompositeShaderUpdater
        next $uniformBlockArray $uniformArray $attributeArray $attributeHandleArray
        my initFields_SimpleCompositeShaderUpdater
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.SimpleCompositeShaderUpdater} ::SimpleCompositeShaderUpdater

namespace eval ::SimpleCompositeShaderUpdater {
}


