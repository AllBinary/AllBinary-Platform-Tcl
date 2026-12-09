#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

if {[info object isa class ::OpenGLFeatureUtil]} {
    oo::define ::OpenGLFeatureUtil superclass ::JObject
} else {
oo::class create ::OpenGLFeatureUtil {
    superclass ::JObject
}
}

oo::define ::OpenGLFeatureUtil {
    method initDefaults_OpenGLFeatureUtil {} {
        my jset anyThreed false
    }
    method initFields_OpenGLFeatureUtil {} {
        
        return
    }
    
    
    constructor {} {
        my initDefaults_OpenGLFeatureUtil
        next
        my initFields_OpenGLFeatureUtil
        set openGLConfiguration [::OpenGLConfiguration::getInstance]
        set features [::Features::getInstance]
        set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
        my jset anyThreed [expr {[$openGLConfiguration isOpenGL] && [expr {[$features isFeature [$openGLFeatureFactory jget OPENGL_2D_AND_3D]] || [$features isFeature [$openGLFeatureFactory jget OPENGL_3D]]}]}]
    }
    

    method isAnyThreed {} {
        return [my jget anyThreed]
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLFeatureUtil} ::OpenGLFeatureUtil

namespace eval ::OpenGLFeatureUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLFeatureUtil new]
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
        return [::OpenGLFeatureUtil::staticGet_instance]
    }
}


