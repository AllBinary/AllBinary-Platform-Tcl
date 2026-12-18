# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ObjectThreedOpenGLProcessor}

if {[info object isa class ::EnableFacesShaderOpenGLProcessor]} {
    oo::define ::EnableFacesShaderOpenGLProcessor superclass ::ObjectThreedOpenGLProcessor
} else {
oo::class create ::EnableFacesShaderOpenGLProcessor {
    superclass ::ObjectThreedOpenGLProcessor
}
}

oo::define ::EnableFacesShaderOpenGLProcessor {
    method initDefaults_EnableFacesShaderOpenGLProcessor {} {
    }
    method initFields_EnableFacesShaderOpenGLProcessor {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method process {gl anyType} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.EnableFacesShaderOpenGLProcessor} ::EnableFacesShaderOpenGLProcessor

namespace eval ::EnableFacesShaderOpenGLProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::EnableFacesShaderOpenGLProcessor new]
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
        return [::EnableFacesShaderOpenGLProcessor::staticGet_instance]
    }
}


