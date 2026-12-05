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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ShaderComposite}

if {[info object isa class ::NullShaderComposite]} {
    oo::define ::NullShaderComposite superclass ::ShaderComposite
} else {
oo::class create ::NullShaderComposite {
    superclass ::ShaderComposite
}
}

oo::define ::NullShaderComposite {
    method initFields_NullShaderComposite {} {
        return
    }
    
    

    constructor {requiresOpenGLVersion shaderArray compositeShaderUpdater shaderInitializer modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor disableProgramShaderOpenGLProcessor} {
        next $requiresOpenGLVersion $shaderArray $compositeShaderUpdater $shaderInitializer $modelViewProjection $colorOpenGLProcessor $vertexOpenGLProcessor $disableProgramShaderOpenGLProcessor
        my initFields_NullShaderComposite
        my jset useProgramShaderOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
    }
}

namespace eval ::NullShaderComposite {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [apply {{jbase args} {set jo [$jbase new {*}$args]; oo::objdefine $jo {
        

        method init {gl} {
        }
    }; return $jo}} ::NullShaderComposite [[::OpenGLCapabilities::getInstance] jget VERSION_2_0] [jarrayfrom [list [::Shader new] [::Shader new]]] [::CompositeShaderUpdater::getInstance] [::ShaderInitializer::getInstance] [::ModelViewProjection::getInstance] [::NullOpenGLProcessorFactory::getInstance] [::NullOpenGLProcessorFactory::getInstance] [::NullOpenGLProcessorFactory::getInstance]]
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
        return [::NullShaderComposite::staticGet_instance]
    }
}


