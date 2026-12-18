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

if {[info object isa class ::VertexAttributePointerOpenGLProcessor]} {
    oo::define ::VertexAttributePointerOpenGLProcessor superclass ::ObjectThreedOpenGLProcessor
} else {
oo::class create ::VertexAttributePointerOpenGLProcessor {
    superclass ::ObjectThreedOpenGLProcessor
}
}

oo::define ::VertexAttributePointerOpenGLProcessor {
    method initDefaults_VertexAttributePointerOpenGLProcessor {} {
    }
    method initFields_VertexAttributePointerOpenGLProcessor {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method process {gl anyType} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.graphics.opengles.VertexAttributePointerOpenGLProcessor} ::VertexAttributePointerOpenGLProcessor

namespace eval ::VertexAttributePointerOpenGLProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::VertexAttributePointerOpenGLProcessor new]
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
        return [::VertexAttributePointerOpenGLProcessor::staticGet_instance]
    }
}


