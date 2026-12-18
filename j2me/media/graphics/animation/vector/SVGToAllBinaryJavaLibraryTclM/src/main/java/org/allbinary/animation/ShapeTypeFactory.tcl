# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.animation

if {[info object isa class ::ShapeTypeFactory]} {
    oo::define ::ShapeTypeFactory superclass ::JObject
} else {
oo::class create ::ShapeTypeFactory {
    superclass ::JObject
}
}

oo::define ::ShapeTypeFactory {
    method initDefaults_ShapeTypeFactory {} {
        my variable KEY_LINE KEY_CIRCLE KEY_RECTANGLE KEY_RECT LINE CIRCLE RECTANGLE
        set KEY_LINE {}
        set KEY_CIRCLE {}
        set KEY_RECTANGLE {}
        set KEY_RECT {}
        set LINE {}
        set CIRCLE {}
        set RECTANGLE {}
    }
    method initFields_ShapeTypeFactory {} {
        my jset KEY_LINE "line"
        my jset KEY_CIRCLE "circle"
        my jset KEY_RECTANGLE "rectangle"
        my jset KEY_RECT "rect"
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_ShapeTypeFactory
        next
        my initFields_ShapeTypeFactory
        my jset LINE [::ShapeType new [my jget KEY_LINE]]
        my jset CIRCLE [::ShapeType new [my jget KEY_CIRCLE]]
        my jset RECTANGLE [::ShapeType new [my jget KEY_RECTANGLE]]
    }
}
jregisterclass {org.allbinary.animation.ShapeTypeFactory} ::ShapeTypeFactory

namespace eval ::ShapeTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ShapeTypeFactory new]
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
        return [::ShapeTypeFactory::staticGet_instance]
    }
}


