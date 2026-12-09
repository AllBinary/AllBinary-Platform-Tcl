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
# package org.allbinary.ai

if {[info object isa class ::ArtificialIntelligenceFactoryInterface]} {
    oo::define ::ArtificialIntelligenceFactoryInterface superclass ::JObject
} else {
oo::class create ::ArtificialIntelligenceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::ArtificialIntelligenceFactoryInterface {
    method initDefaults_ArtificialIntelligenceFactoryInterface {} {
    }
    method initFields_ArtificialIntelligenceFactoryInterface {} {
        return
    }
    

    method getInstance {anyType} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.ai.ArtificialIntelligenceFactoryInterface} ::ArtificialIntelligenceFactoryInterface

namespace eval ::ArtificialIntelligenceFactoryInterface {
}


