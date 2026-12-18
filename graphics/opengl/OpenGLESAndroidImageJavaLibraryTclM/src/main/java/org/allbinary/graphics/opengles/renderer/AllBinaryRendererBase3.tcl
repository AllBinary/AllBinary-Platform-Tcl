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
# package org.allbinary.graphics.opengles.renderer

if {[info object isa class ::AllBinaryRendererBase3]} {
    oo::define ::AllBinaryRendererBase3 superclass ::JObject
} else {
oo::class create ::AllBinaryRendererBase3 {
    superclass ::JObject
}
}

oo::define ::AllBinaryRendererBase3 {
    method initDefaults_AllBinaryRendererBase3 {} {
        my variable list
        set list {}
    }
    method initFields_AllBinaryRendererBase3 {} {
        my jset list [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_AllBinaryRendererBase3
        next
        my initFields_AllBinaryRendererBase3
    }
    

    method update {gl} {
        my variable list
        while {[expr {[$list size] > 0}]} {
            set openGLESImage [$list removeAt 0]
            if {[expr {$openGLESImage ne {}}]} {
                $openGLESImage set $gl
            }
        }
    }
    

    method add {image} {
        [my jget list] add $image
    }
}
jregisterclass {org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3} ::AllBinaryRendererBase3

namespace eval ::AllBinaryRendererBase3 {
}


