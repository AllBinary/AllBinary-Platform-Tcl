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
# package org.allbinary.math

if {[info object isa class ::Angle]} {
    oo::define ::Angle superclass ::JObject
} else {
oo::class create ::Angle {
    superclass ::JObject
}
}

oo::define ::Angle {
    method initDefaults_Angle {} {
        my jset value 0
    }
    method initFields_Angle {} {
        
        return
    }
    
    constructor {angle} {
        my initDefaults_Angle
        next
        my initFields_Angle
        my jset value $angle
    }
    

    method getValue {} {
        return [my jget value]
    }
}
jregisterclass {org.allbinary.math.Angle} ::Angle

namespace eval ::Angle {
}


