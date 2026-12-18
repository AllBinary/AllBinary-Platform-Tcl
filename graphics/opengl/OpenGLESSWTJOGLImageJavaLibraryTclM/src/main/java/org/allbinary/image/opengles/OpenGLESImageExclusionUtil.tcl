# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.opengles

if {[info object isa class ::OpenGLESImageExclusionUtil]} {
    oo::define ::OpenGLESImageExclusionUtil superclass ::JObject
} else {
oo::class create ::OpenGLESImageExclusionUtil {
    superclass ::JObject
}
}

oo::define ::OpenGLESImageExclusionUtil {
    method initDefaults_OpenGLESImageExclusionUtil {} {
        my variable EXCLUSION list
        set EXCLUSION {}
        set list {}
    }
    method initFields_OpenGLESImageExclusionUtil {} {
        my jset EXCLUSION "font"
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_OpenGLESImageExclusionUtil
        next
        my initFields_OpenGLESImageExclusionUtil
    }
    

    method isCustomScaling {image} {
        my variable list
        set imageName [$image getName]
        set isNormalScaling [expr {[expr {[$list size] == 0}] || [jstartswith $imageName [my jget EXCLUSION]]}]
        if {$isNormalScaling} {
            return false
        } else {
            set size [$list size]
            set name {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set name [$list get $index]
                if {[jstartswith $imageName $name]} {
                    set isNormalScaling true
                }
            }
        }
        if {$isNormalScaling} {
            return false
        } else {
            return true
        }
    }
}
jregisterclass {org.allbinary.image.opengles.OpenGLESImageExclusionUtil} ::OpenGLESImageExclusionUtil

namespace eval ::OpenGLESImageExclusionUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLESImageExclusionUtil new]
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
        return [::OpenGLESImageExclusionUtil::staticGet_instance]
    }
}


