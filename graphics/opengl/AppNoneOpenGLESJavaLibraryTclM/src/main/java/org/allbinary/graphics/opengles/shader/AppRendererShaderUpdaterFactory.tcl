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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ShaderUpdater}

if {[info object isa class ::AppRendererShaderUpdaterFactory]} {
    oo::define ::AppRendererShaderUpdaterFactory superclass ::ShaderUpdater
} else {
oo::class create ::AppRendererShaderUpdaterFactory {
    superclass ::ShaderUpdater
}
}

oo::define ::AppRendererShaderUpdaterFactory {
    method initDefaults_AppRendererShaderUpdaterFactory {} {
        my variable NULL_SHADER_COMPOSITE_ARRAY shaderCompositeArray shaderOpenGLProcessorArray
        set NULL_SHADER_COMPOSITE_ARRAY {}
        set shaderCompositeArray {}
        set shaderOpenGLProcessorArray {}
    }
    method initFields_AppRendererShaderUpdaterFactory {} {
        my jset NULL_SHADER_COMPOSITE_ARRAY [jarray 0 {} {ClassOrInterfaceType}]
        my jset shaderCompositeArray [my jget NULL_SHADER_COMPOSITE_ARRAY]
        my jset shaderOpenGLProcessorArray [jarray 0 {} {ClassOrInterfaceType}]
        return
    }

    constructor {} {
        my initDefaults_AppRendererShaderUpdaterFactory
        next
        my initFields_AppRendererShaderUpdaterFactory
    }
    
    

    method getTestShaders {} {
        return [my jget shaderOpenGLProcessorArray]
    }
    

    method setShaderComposite {object3d} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.AppRendererShaderUpdaterFactory} ::AppRendererShaderUpdaterFactory

namespace eval ::AppRendererShaderUpdaterFactory {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::AppRendererShaderUpdaterFactory new]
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
        return [::AppRendererShaderUpdaterFactory::staticGet_instanceC]
    }
}


