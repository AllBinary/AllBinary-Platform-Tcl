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

if {[info object isa class ::ArtificialIntelligenceCompositeInterface]} {
    oo::define ::ArtificialIntelligenceCompositeInterface superclass ::JObject
} else {
oo::class create ::ArtificialIntelligenceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::ArtificialIntelligenceCompositeInterface {
    method initDefaults_ArtificialIntelligenceCompositeInterface {} {
    }
    method initFields_ArtificialIntelligenceCompositeInterface {} {
        return
    }
    

    method getArtificialIntelligenceInterface {} {
        ::error [jexception AbstractMethodError getArtificialIntelligenceInterface]
    }
}
jregisterclass {org.allbinary.ai.ArtificialIntelligenceCompositeInterface} ::ArtificialIntelligenceCompositeInterface

namespace eval ::ArtificialIntelligenceCompositeInterface {
}


