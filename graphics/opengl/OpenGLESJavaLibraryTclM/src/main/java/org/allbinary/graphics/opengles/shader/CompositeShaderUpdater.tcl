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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ShaderUpdater}

if {[info object isa class ::CompositeShaderUpdater]} {
    oo::define ::CompositeShaderUpdater superclass ::ShaderUpdater
} else {
oo::class create ::CompositeShaderUpdater {
    superclass ::ShaderUpdater
}
}

oo::define ::CompositeShaderUpdater {
    method initDefaults_CompositeShaderUpdater {} {
        my jset commonSeps {}
        my jset shaderStrings {}
        my jset uniformBlockHandleArray {}
        my jset uniformBlockArray {}
        my jset uniformHandleArray {}
        my jset uniformArray {}
        my jset attributeHandleArray {}
        my jset attributeArray {}
    }
    method initFields_CompositeShaderUpdater {} {
        my jset commonSeps [::CommonSeps::getInstance]
        my jset shaderStrings [::ShaderStrings::getInstance]
        
        
        
        
        
        
        return
    }
    
    
    constructor {uniformBlockArray uniformArray attributeArray attributeHandleArray} {
        my initDefaults_CompositeShaderUpdater
        next
        my initFields_CompositeShaderUpdater
        my jset uniformBlockArray $uniformBlockArray
        my jset uniformBlockHandleArray [jarray [[my jget uniformBlockArray] length] 0 {INT}]
        my jset uniformArray $uniformArray
        my jset uniformHandleArray [jarray [[my jget uniformArray] length] 0 {INT}]
        my jset attributeArray $attributeArray
        my jset attributeHandleArray $attributeHandleArray
    }
    
    method onSurfaceCreated {args} {
        if {[llength $args] == 3} {
            lassign $args gl eglConfig programHandle
            return
        }
        return [next {*}$args]
    }
    

    method onSurfaceDestroyed {gl} {
    }
}
jregisterclass {org.allbinary.graphics.opengles.shader.CompositeShaderUpdater} ::CompositeShaderUpdater

namespace eval ::CompositeShaderUpdater {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::CompositeShaderUpdater new [[::StringUtil::getInstance] getArrayInstance] [[::StringUtil::getInstance] getArrayInstance] [[::StringUtil::getInstance] getArrayInstance] [[::NullUtil::getInstance] jget NULL_INT_ARRAY]]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::CompositeShaderUpdater::staticGet_instanceC]
    }
}


