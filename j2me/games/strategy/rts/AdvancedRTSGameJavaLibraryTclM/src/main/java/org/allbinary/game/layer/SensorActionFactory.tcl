# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::SensorActionFactory]} {
    oo::define ::SensorActionFactory superclass ::JObject
} else {
oo::class create ::SensorActionFactory {
    superclass ::JObject
}
}

oo::define ::SensorActionFactory {
    method initDefaults_SensorActionFactory {} {
        my variable ATTACK EVADE
        set ATTACK {}
        set EVADE {}
    }
    method initFields_SensorActionFactory {} {
        my jset ATTACK [::SensorAction new "Attack"]
        my jset EVADE [::SensorAction new "Evade"]
        return
    }
    
    
    constructor {} {
        my initDefaults_SensorActionFactory
        next
        my initFields_SensorActionFactory
    }
}
jregisterclass {org.allbinary.game.layer.SensorActionFactory} ::SensorActionFactory

namespace eval ::SensorActionFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SensorActionFactory new]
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
        return [::SensorActionFactory::staticGet_instance]
    }
}


