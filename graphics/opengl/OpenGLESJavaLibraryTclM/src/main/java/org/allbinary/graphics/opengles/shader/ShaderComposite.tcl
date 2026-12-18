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

if {[info object isa class ::ShaderComposite]} {
    oo::define ::ShaderComposite superclass ::JObject
} else {
oo::class create ::ShaderComposite {
    superclass ::JObject
}
}

oo::define ::ShaderComposite {
    method initDefaults_ShaderComposite {} {
        my variable disableProgramShaderOpenGLProcessor requiresOpenGLVersion shaderArray shaderInitializer compositeShaderUpdater modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor useProgramShaderOpenGLProcessor shaderMatrixOpenGLProcessor colorEnableVertexAttribArrayOpenGLProcessor normalEnableVertexAttribArrayOpenGLProcessor vertexEnableVertexAttribArrayOpenGLProcessor textureEnableVertexAttribArrayOpenGLProcessor colorDisableVertexAttribArrayOpenGLProcessor normalDisableVertexAttribArrayOpenGLProcessor vertexDisableVertexAttribArrayOpenGLProcessor textureDisableVertexAttribArrayOpenGLProcessor uniformLightPositionOpenGLProcessor uniformLightColorOpenGLProcessor uniformCameraPositionOpenGLProcessor uniformTextureUnitOpenGLProcessor programHandle
        set disableProgramShaderOpenGLProcessor {}
        set requiresOpenGLVersion {}
        set shaderArray {}
        set shaderInitializer {}
        set compositeShaderUpdater {}
        set modelViewProjection {}
        set colorOpenGLProcessor {}
        set vertexOpenGLProcessor {}
        set useProgramShaderOpenGLProcessor {}
        set shaderMatrixOpenGLProcessor {}
        set colorEnableVertexAttribArrayOpenGLProcessor {}
        set normalEnableVertexAttribArrayOpenGLProcessor {}
        set vertexEnableVertexAttribArrayOpenGLProcessor {}
        set textureEnableVertexAttribArrayOpenGLProcessor {}
        set colorDisableVertexAttribArrayOpenGLProcessor {}
        set normalDisableVertexAttribArrayOpenGLProcessor {}
        set vertexDisableVertexAttribArrayOpenGLProcessor {}
        set textureDisableVertexAttribArrayOpenGLProcessor {}
        set uniformLightPositionOpenGLProcessor {}
        set uniformLightColorOpenGLProcessor {}
        set uniformCameraPositionOpenGLProcessor {}
        set uniformTextureUnitOpenGLProcessor {}
        set programHandle 0
    }
    method initFields_ShaderComposite {} {
        
        
        
        
        
        
        
        
        my jset useProgramShaderOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset shaderMatrixOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset colorEnableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset normalEnableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset vertexEnableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset textureEnableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset colorDisableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset normalDisableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset vertexDisableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset textureDisableVertexAttribArrayOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset uniformLightPositionOpenGLProcessor [::NullOpenGLTextureProcessor::getInstance]
        my jset uniformLightColorOpenGLProcessor [::NullOpenGLTextureProcessor::getInstance]
        my jset uniformCameraPositionOpenGLProcessor [::NullOpenGLTextureProcessor::getInstance]
        my jset uniformTextureUnitOpenGLProcessor [::NullOpenGLTextureProcessor::getInstance]
        
        return
    }
    
    constructor {requiresOpenGLVersion shaderArray compositeShaderUpdater shaderInitializer modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor disableProgramShaderOpenGLProcessor} {
        my initDefaults_ShaderComposite
        next
        my initFields_ShaderComposite
        my jset requiresOpenGLVersion $requiresOpenGLVersion
        my jset shaderArray $shaderArray
        my jset shaderInitializer $shaderInitializer
        my jset compositeShaderUpdater $compositeShaderUpdater
        my jset modelViewProjection $modelViewProjection
        my jset colorOpenGLProcessor $colorOpenGLProcessor
        my jset vertexOpenGLProcessor $vertexOpenGLProcessor
        my jset disableProgramShaderOpenGLProcessor $disableProgramShaderOpenGLProcessor
    }
    

    method init {gl} {
        my jset programHandle [[my jget shaderInitializer] init $gl [my jget shaderArray] [[my jget compositeShaderUpdater] jget attributeArray]]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.ShaderComposite} ::ShaderComposite

namespace eval ::ShaderComposite {
}


