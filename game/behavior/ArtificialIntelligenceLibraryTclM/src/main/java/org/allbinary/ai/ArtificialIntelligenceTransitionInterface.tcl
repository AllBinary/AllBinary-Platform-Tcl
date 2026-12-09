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

if {[info object isa class ::ArtificialIntelligenceTransitionInterface]} {
    oo::define ::ArtificialIntelligenceTransitionInterface superclass ::JObject
} else {
oo::class create ::ArtificialIntelligenceTransitionInterface {
    superclass ::JObject
}
}

oo::define ::ArtificialIntelligenceTransitionInterface {
    method initDefaults_ArtificialIntelligenceTransitionInterface {} {
    }
    method initFields_ArtificialIntelligenceTransitionInterface {} {
        return
    }
    

    method transition {} {
        ::error [jexception AbstractMethodError transition]
    }
}
jregisterclass {org.allbinary.ai.ArtificialIntelligenceTransitionInterface} ::ArtificialIntelligenceTransitionInterface

namespace eval ::ArtificialIntelligenceTransitionInterface {
}


