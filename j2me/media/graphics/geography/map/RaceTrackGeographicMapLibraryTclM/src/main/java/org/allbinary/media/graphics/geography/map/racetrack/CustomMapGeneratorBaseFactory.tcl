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
# package org.allbinary.media.graphics.geography.map.racetrack

if {[info object isa class ::CustomMapGeneratorBaseFactory]} {
    oo::define ::CustomMapGeneratorBaseFactory superclass ::JObject
} else {
oo::class create ::CustomMapGeneratorBaseFactory {
    superclass ::JObject
}
}

oo::define ::CustomMapGeneratorBaseFactory {
    method initDefaults_CustomMapGeneratorBaseFactory {} {
    }
    method initFields_CustomMapGeneratorBaseFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_CustomMapGeneratorBaseFactory
        next
        my initFields_CustomMapGeneratorBaseFactory
    }
    

    method create {raceTrackGeographicMap} {
        return [::CustomMapGeneratorBase new]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory} ::CustomMapGeneratorBaseFactory

namespace eval ::CustomMapGeneratorBaseFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CustomMapGeneratorBaseFactory new]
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
        return [::CustomMapGeneratorBaseFactory::staticGet_instance]
    }
}


