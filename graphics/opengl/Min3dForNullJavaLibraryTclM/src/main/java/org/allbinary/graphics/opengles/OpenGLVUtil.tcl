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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OpenGLVUtilBase}

if {[info object isa class ::OpenGLVUtil]} {
    oo::define ::OpenGLVUtil superclass ::OpenGLVUtilBase
} else {
oo::class create ::OpenGLVUtil {
    superclass ::OpenGLVUtilBase
}
}

oo::define ::OpenGLVUtil {
    method initDefaults_OpenGLVUtil {} {
    }
    method initFields_OpenGLVUtil {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLVUtil
        next
        my initFields_OpenGLVUtil
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLVUtil} ::OpenGLVUtil

namespace eval ::OpenGLVUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLVUtil new]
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
        return [::OpenGLVUtil::staticGet_instance]
    }
}


