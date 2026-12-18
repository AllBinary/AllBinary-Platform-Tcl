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

if {[info object isa class ::ShapeType]} {
    oo::define ::ShapeType superclass ::JObject
} else {
oo::class create ::ShapeType {
    superclass ::JObject
}
}

oo::define ::ShapeType {
    method initDefaults_ShapeType {} {
        my variable name
        set name {}
    }
    method initFields_ShapeType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_ShapeType
        next
        my jset name $name
    }
    

    method getName {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.animation.ShapeType} ::ShapeType

namespace eval ::ShapeType {
}


