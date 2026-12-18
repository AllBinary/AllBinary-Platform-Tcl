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
# package org.allbinary.business.advertisement

if {[info object isa class ::BottomLimiter]} {
    oo::define ::BottomLimiter superclass ::JObject
} else {
oo::class create ::BottomLimiter {
    superclass ::JObject
}
}

oo::define ::BottomLimiter {
    method initDefaults_BottomLimiter {} {
        my variable bottom deltaY lower higher
        set bottom 0
        set deltaY 0
        set lower 0
        set higher 0
    }
    method initFields_BottomLimiter {} {
        
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_BottomLimiter
        next
    }
    

    method init {lower higher} {
        my jset lower $lower
        my jset higher $higher
    }
    

    method update {} {
        my variable deltaY
        set displayInfo [::DisplayInfoSingleton::getInstance]
        set gameAdState [[::GameAdStateFactory::getInstance] getCurrentInstance]
        if {[$gameAdState isShowingAt]} {
            my jset deltaY [my jget higher]
        } else {
            my jset deltaY [my jget lower]
        }
        my jset bottom [jint [expr {[$displayInfo getLastHeight] - $deltaY}]]
    }
    

    method getDeltaY {} {
        return [my jget deltaY]
    }
    

    method getBottom {} {
        return [my jget bottom]
    }
}
jregisterclass {org.allbinary.business.advertisement.BottomLimiter} ::BottomLimiter

namespace eval ::BottomLimiter {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BottomLimiter new]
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
        return [::BottomLimiter::staticGet_instance]
    }
}


