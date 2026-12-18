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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ObjectThreedOpenGLProcessor}

if {[info object isa class ::TextureAttributePointerOpenGLProcessor]} {
    oo::define ::TextureAttributePointerOpenGLProcessor superclass ::ObjectThreedOpenGLProcessor
} else {
oo::class create ::TextureAttributePointerOpenGLProcessor {
    superclass ::ObjectThreedOpenGLProcessor
}
}

oo::define ::TextureAttributePointerOpenGLProcessor {
    method initDefaults_TextureAttributePointerOpenGLProcessor {} {
    }
    method initFields_TextureAttributePointerOpenGLProcessor {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method process {gl anyType} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.graphics.opengles.TextureAttributePointerOpenGLProcessor} ::TextureAttributePointerOpenGLProcessor

namespace eval ::TextureAttributePointerOpenGLProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TextureAttributePointerOpenGLProcessor new]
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
        return [::TextureAttributePointerOpenGLProcessor::staticGet_instance]
    }
}


