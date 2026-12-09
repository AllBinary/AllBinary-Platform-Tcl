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
    method initDefaults_NullShaderComposite {} {
    }
    method initFields_NullShaderComposite {} {
        return
    }
    
    
    constructor {requiresOpenGLVersion shaderArray compositeShaderUpdater shaderInitializer modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor disableProgramShaderOpenGLProcessor} {
        my initDefaults_NullShaderComposite
        next $requiresOpenGLVersion $shaderArray $compositeShaderUpdater $shaderInitializer $modelViewProjection $colorOpenGLProcessor $vertexOpenGLProcessor $disableProgramShaderOpenGLProcessor
        my initFields_NullShaderComposite
        my jset useProgramShaderOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.NullShaderComposite} ::NullShaderComposite

namespace eval ::NullShaderComposite {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NullShaderComposite_NullShaderComposite_Anon_instance_1 new [[::OpenGLCapabilities::getInstance] jget VERSION_2_0] [jarrayfrom [list [::Shader new] [::Shader new]] {ClassOrInterfaceType}] [::CompositeShaderUpdater::getInstance] [::ShaderInitializer::getInstance] [::ModelViewProjection::getInstance] [::NullOpenGLProcessorFactory::getInstance] [::NullOpenGLProcessorFactory::getInstance] [::NullOpenGLProcessorFactory::getInstance]]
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

if {[info object isa class ::NullShaderComposite_NullShaderComposite_Anon_instance_1]} {
    oo::define ::NullShaderComposite_NullShaderComposite_Anon_instance_1 superclass ::NullShaderComposite
} else {
oo::class create ::NullShaderComposite_NullShaderComposite_Anon_instance_1 {
    superclass ::NullShaderComposite
}
}

oo::define ::NullShaderComposite_NullShaderComposite_Anon_instance_1 {
    method initDefaults_NullShaderComposite_NullShaderComposite_Anon_instance_1 {} {
    }
    method initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1 {} {
        return
    }
        
    constructor {jarg0 jarg1 jarg2 jarg3 jarg4 jarg5 jarg6 jarg7} {
        my initDefaults_NullShaderComposite_NullShaderComposite_Anon_instance_1
            next $jarg0 $jarg1 $jarg2 $jarg3 $jarg4 $jarg5 $jarg6 $jarg7
            my initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1
        }
        
        method init {args} {
        if {[llength $args] == 1} {
            lassign $args gl
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.NullShaderComposite_NullShaderComposite_Anon_instance_1} ::NullShaderComposite_NullShaderComposite_Anon_instance_1

namespace eval ::NullShaderComposite_NullShaderComposite_Anon_instance_1 {
}


