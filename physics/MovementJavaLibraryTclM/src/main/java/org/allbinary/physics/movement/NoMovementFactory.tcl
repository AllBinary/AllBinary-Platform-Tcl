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
# package org.allbinary.physics.movement

if {[info object isa class ::NoMovementFactory]} {
    oo::define ::NoMovementFactory superclass ::JObject
} else {
oo::class create ::NoMovementFactory {
    superclass ::JObject
}
}

oo::define ::NoMovementFactory {
    method initDefaults_NoMovementFactory {} {
        my variable movement
        set movement {}
    }
    method initFields_NoMovementFactory {} {
        my jset movement [::Movement new]
        return
    }

    constructor {} {
        my initDefaults_NoMovementFactory
        next
        my initFields_NoMovementFactory
    }
    
    

    method getMovmentInstance {} {
        return [my jget movement]
    }
}
jregisterclass {org.allbinary.physics.movement.NoMovementFactory} ::NoMovementFactory

namespace eval ::NoMovementFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NoMovementFactory new]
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
        return [::NoMovementFactory::staticGet_instance]
    }
}


