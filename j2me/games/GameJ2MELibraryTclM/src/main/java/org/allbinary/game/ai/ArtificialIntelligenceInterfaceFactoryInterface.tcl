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
# package org.allbinary.game.ai

if {[info object isa class ::ArtificialIntelligenceInterfaceFactoryInterface]} {
    oo::define ::ArtificialIntelligenceInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::ArtificialIntelligenceInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::ArtificialIntelligenceInterfaceFactoryInterface {
    method initDefaults_ArtificialIntelligenceInterfaceFactoryInterface {} {
    }
    method initFields_ArtificialIntelligenceInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface} ::ArtificialIntelligenceInterfaceFactoryInterface

namespace eval ::ArtificialIntelligenceInterfaceFactoryInterface {
}


