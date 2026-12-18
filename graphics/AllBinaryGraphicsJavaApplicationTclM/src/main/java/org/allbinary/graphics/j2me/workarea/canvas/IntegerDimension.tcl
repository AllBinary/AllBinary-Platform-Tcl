#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.graphics.j2me.workarea.canvas

if {[info object isa class ::IntegerDimension]} {
    oo::define ::IntegerDimension superclass ::JObject
} else {
oo::class create ::IntegerDimension {
    superclass ::JObject
}
}

oo::define ::IntegerDimension {
    method initDefaults_IntegerDimension {} {
        my variable width height
        set width 0
        set height 0
    }
    method initFields_IntegerDimension {} {
        
        
        return
    }
    
    constructor {width height} {
        my initDefaults_IntegerDimension
        next
        my setWidth $width
        my setHeight $height
    }
    

    method getWidth {} {
        return [my jget width]
    }
    

    method setWidth {width} {
        my jset width $width
    }
    

    method getHeight {} {
        return [my jget height]
    }
    

    method setHeight {height} {
        my jset height $height
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension} ::IntegerDimension

namespace eval ::IntegerDimension {
}


