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
# package org.allbinary.graphics.displayable

if {[info object isa class ::GameTickDisplayInfoSingleton]} {
    oo::define ::GameTickDisplayInfoSingleton superclass ::JObject
} else {
oo::class create ::GameTickDisplayInfoSingleton {
    superclass ::JObject
}
}

oo::define ::GameTickDisplayInfoSingleton {
    method initDefaults_GameTickDisplayInfoSingleton {} {
        my variable displayInfoSingleton lastWidth lastHeight lastHalfWidth lastHalfHeight
        set displayInfoSingleton {}
        set lastWidth 0
        set lastHeight 0
        set lastHalfWidth 0
        set lastHalfHeight 0
    }
    method initFields_GameTickDisplayInfoSingleton {} {
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset lastWidth [[my jget displayInfoSingleton] getLastWidth]
        my jset lastHeight [[my jget displayInfoSingleton] getLastHeight]
        my jset lastHalfWidth [[my jget displayInfoSingleton] getLastHalfWidth]
        my jset lastHalfHeight [[my jget displayInfoSingleton] getLastHalfHeight]
        return
    }

    constructor {} {
        my initDefaults_GameTickDisplayInfoSingleton
        next
        my initFields_GameTickDisplayInfoSingleton
    }
    
    

    method update {} {
        my variable displayInfoSingleton
        my jset lastWidth [$displayInfoSingleton getLastWidth]
        my jset lastHeight [$displayInfoSingleton getLastHeight]
        my jset lastHalfWidth [$displayInfoSingleton getLastHalfWidth]
        my jset lastHalfHeight [$displayInfoSingleton getLastHalfHeight]
    }
    

    method getLastWidth {} {
        return [my jget lastWidth]
    }
    

    method getLastHeight {} {
        return [my jget lastHeight]
    }
    

    method getLastHalfWidth {} {
        return [my jget lastHalfWidth]
    }
    

    method getLastHalfHeight {} {
        return [my jget lastHalfHeight]
    }
}
jregisterclass {org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton} ::GameTickDisplayInfoSingleton

namespace eval ::GameTickDisplayInfoSingleton {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameTickDisplayInfoSingleton new]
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
        return [::GameTickDisplayInfoSingleton::staticGet_instance]
    }
}


