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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomMapGeneratorBaseFactory}

if {[info object isa class ::CustomMapGeneratorFactory]} {
    oo::define ::CustomMapGeneratorFactory superclass ::CustomMapGeneratorBaseFactory
} else {
oo::class create ::CustomMapGeneratorFactory {
    superclass ::CustomMapGeneratorBaseFactory
}
}

oo::define ::CustomMapGeneratorFactory {
    method initDefaults_CustomMapGeneratorFactory {} {
    }
    method initFields_CustomMapGeneratorFactory {} {
        return
    }

    constructor {} {
        my initDefaults_CustomMapGeneratorFactory
        next
        my initFields_CustomMapGeneratorFactory
    }
    

    method create {raceTrackGeographicMap} {
        return [::CustomMapGenerator new $raceTrackGeographicMap]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorFactory} ::CustomMapGeneratorFactory

namespace eval ::CustomMapGeneratorFactory {
}


