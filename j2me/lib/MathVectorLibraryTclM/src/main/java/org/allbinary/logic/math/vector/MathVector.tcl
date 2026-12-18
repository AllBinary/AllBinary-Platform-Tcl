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
# package org.allbinary.logic.math.vector

if {[info object isa class ::MathVector]} {
    oo::define ::MathVector superclass ::JObject
} else {
oo::class create ::MathVector {
    superclass ::JObject
}
}

oo::define ::MathVector {
    method initDefaults_MathVector {} {
        my variable magnitudeBasicDecimal direction resultBasicDecimal
        set magnitudeBasicDecimal {}
        set direction 0
        set resultBasicDecimal {}
    }
    method initFields_MathVector {} {
        
        
        
        return
    }
    
    constructor {magnitudeBasicDecimal direction} {
        my initDefaults_MathVector
        next
        my jset magnitudeBasicDecimal $magnitudeBasicDecimal
        my jset direction $direction
    }
    

    method getMagnitude {} {
        return [my jget magnitudeBasicDecimal]
    }
    

    method getDirection {} {
        return [my jget direction]
    }
    

    method getResult {} {
        return [my jget resultBasicDecimal]
    }
}
jregisterclass {org.allbinary.logic.math.vector.MathVector} ::MathVector {::MathVectorInterface}

namespace eval ::MathVector {
}


