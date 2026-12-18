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
# package org.allbinary.media.image

if {[info object isa class ::ImageUnifierCell]} {
    oo::define ::ImageUnifierCell superclass ::JObject
} else {
oo::class create ::ImageUnifierCell {
    superclass ::JObject
}
}

oo::define ::ImageUnifierCell {
    method initDefaults_ImageUnifierCell {} {
        my variable width height
        set width {}
        set height {}
    }
    method initFields_ImageUnifierCell {} {
        
        
        return
    }
    
    constructor {width height} {
        my initDefaults_ImageUnifierCell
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
jregisterclass {org.allbinary.media.image.ImageUnifierCell} ::ImageUnifierCell

namespace eval ::ImageUnifierCell {
}


