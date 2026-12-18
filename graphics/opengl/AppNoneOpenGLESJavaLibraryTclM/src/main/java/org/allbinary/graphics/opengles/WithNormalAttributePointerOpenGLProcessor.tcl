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

if {[info object isa class ::WithNormalAttributePointerOpenGLProcessor]} {
    oo::define ::WithNormalAttributePointerOpenGLProcessor superclass ::ObjectThreedOpenGLProcessor
} else {
oo::class create ::WithNormalAttributePointerOpenGLProcessor {
    superclass ::ObjectThreedOpenGLProcessor
}
}

oo::define ::WithNormalAttributePointerOpenGLProcessor {
    method initDefaults_WithNormalAttributePointerOpenGLProcessor {} {
    }
    method initFields_WithNormalAttributePointerOpenGLProcessor {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method process {gl aObject3d} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.graphics.opengles.WithNormalAttributePointerOpenGLProcessor} ::WithNormalAttributePointerOpenGLProcessor

namespace eval ::WithNormalAttributePointerOpenGLProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WithNormalAttributePointerOpenGLProcessor new]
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
        return [::WithNormalAttributePointerOpenGLProcessor::staticGet_instance]
    }
}


