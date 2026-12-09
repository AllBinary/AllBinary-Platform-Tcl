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

if {[info object isa class ::CustomMapGeneratorBase]} {
    oo::define ::CustomMapGeneratorBase superclass ::JObject
} else {
oo::class create ::CustomMapGeneratorBase {
    superclass ::JObject
}
}

oo::define ::CustomMapGeneratorBase {
    method initDefaults_CustomMapGeneratorBase {} {
    }
    method initFields_CustomMapGeneratorBase {} {
        return
    }

    constructor {} {
        my initDefaults_CustomMapGeneratorBase
        next
        my initFields_CustomMapGeneratorBase
    }
    

    method copyMapIntoCustomMap {} {
    }
    

    method getCustomMapArray {} {
        return [[::NullUtil::getInstance] jget NULL_INT_ARRAY_ARRAY]
    }
    

    method getCustomType {column row currentType} {
        return [expr {-1}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase} ::CustomMapGeneratorBase

namespace eval ::CustomMapGeneratorBase {
}


