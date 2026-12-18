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
# package org.allbinary.graphics.color

if {[info object isa class ::ColorCacheable]} {
    oo::define ::ColorCacheable superclass ::JObject
} else {
oo::class create ::ColorCacheable {
    superclass ::JObject
}
}

oo::define ::ColorCacheable {
    method initDefaults_ColorCacheable {} {
        my variable key color
        set key {}
        set color {}
    }
    method initFields_ColorCacheable {} {
        
        
        return
    }
    
    constructor {key} {
        my initDefaults_ColorCacheable
        next
        my jset key $key
        my jset color [::Color new [junbox $key intValue]]
    }
    

    method getKey {} {
        return [my jget key]
    }
    

    method getColor {} {
        return [my jget color]
    }
    

    method setColor {color} {
        my jset color $color
    }
}
jregisterclass {org.allbinary.graphics.color.ColorCacheable} ::ColorCacheable {::CacheableInterface}

namespace eval ::ColorCacheable {
}


