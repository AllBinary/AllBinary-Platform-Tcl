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
# package org.allbinary.graphics.opengles

if {[info object isa class ::OrthogonalLightingOpenGLProcessorFactory]} {
    oo::define ::OrthogonalLightingOpenGLProcessorFactory superclass ::JObject
} else {
oo::class create ::OrthogonalLightingOpenGLProcessorFactory {
    superclass ::JObject
}
}

oo::define ::OrthogonalLightingOpenGLProcessorFactory {
    method initDefaults_OrthogonalLightingOpenGLProcessorFactory {} {
        my variable sceneLightingOrthogonalModeOpenGLProcessor sceneLightsOrthogonalModeOpenGLProcessor
        set sceneLightingOrthogonalModeOpenGLProcessor {}
        set sceneLightsOrthogonalModeOpenGLProcessor {}
    }
    method initFields_OrthogonalLightingOpenGLProcessorFactory {} {
        my jset sceneLightingOrthogonalModeOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        my jset sceneLightsOrthogonalModeOpenGLProcessor [::NullOpenGLProcessorFactory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_OrthogonalLightingOpenGLProcessorFactory
        next
        my initFields_OrthogonalLightingOpenGLProcessorFactory
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory} ::OrthogonalLightingOpenGLProcessorFactory

namespace eval ::OrthogonalLightingOpenGLProcessorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OrthogonalLightingOpenGLProcessorFactory new]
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
        return [::OrthogonalLightingOpenGLProcessorFactory::staticGet_instance]
    }
}


