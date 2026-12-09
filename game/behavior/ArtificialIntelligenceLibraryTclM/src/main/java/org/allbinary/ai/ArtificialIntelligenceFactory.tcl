# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.ai

if {[info object isa class ::ArtificialIntelligenceFactory]} {
    oo::define ::ArtificialIntelligenceFactory superclass ::JObject
} else {
oo::class create ::ArtificialIntelligenceFactory {
    superclass ::JObject
}
}

oo::define ::ArtificialIntelligenceFactory {
    method initDefaults_ArtificialIntelligenceFactory {} {
    }
    method initFields_ArtificialIntelligenceFactory {} {
        return
    }

    constructor {} {
        my initDefaults_ArtificialIntelligenceFactory
        next
        my initFields_ArtificialIntelligenceFactory
    }
    

    method getInstance {anyType} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.ai.ArtificialIntelligenceFactory} ::ArtificialIntelligenceFactory {::ArtificialIntelligenceFactoryInterface}

namespace eval ::ArtificialIntelligenceFactory {
}


