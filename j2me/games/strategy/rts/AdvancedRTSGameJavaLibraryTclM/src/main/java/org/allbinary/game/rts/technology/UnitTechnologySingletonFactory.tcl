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
# package org.allbinary.game.rts.technology

if {[info object isa class ::UnitTechnologySingletonFactory]} {
    oo::define ::UnitTechnologySingletonFactory superclass ::JObject
} else {
oo::class create ::UnitTechnologySingletonFactory {
    superclass ::JObject
}
}

oo::define ::UnitTechnologySingletonFactory {
    method initDefaults_UnitTechnologySingletonFactory {} {
        my jset damage 0
        my jset health 0
        my jset reload 0
        my jset repair 0
        my jset speed 0
    }
    method initFields_UnitTechnologySingletonFactory {} {
        
        
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_UnitTechnologySingletonFactory
        next
        my initFields_UnitTechnologySingletonFactory
    }
    

    method init {} {
        my setDamage 0
        my setHealth 0
        my setReload 0
        my setRepair 0
        my setSpeed 0
    }
    

    method getDamage {} {
        return [my jget damage]
    }
    

    method setDamage {damage} {
        my jset damage $damage
    }
    

    method getHealth {} {
        return [my jget health]
    }
    

    method setHealth {health} {
        my jset health $health
    }
    

    method getReload {} {
        return [my jget reload]
    }
    

    method setReload {reload} {
        my jset reload $reload
    }
    

    method getRepair {} {
        return [my jget repair]
    }
    

    method setRepair {repair} {
        my jset repair $repair
    }
    

    method getSpeed {} {
        return [my jget speed]
    }
    

    method setSpeed {speed} {
        my jset speed $speed
    }
}
jregisterclass {org.allbinary.game.rts.technology.UnitTechnologySingletonFactory} ::UnitTechnologySingletonFactory

namespace eval ::UnitTechnologySingletonFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::UnitTechnologySingletonFactory new]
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
        return [::UnitTechnologySingletonFactory::staticGet_instance]
    }
}


