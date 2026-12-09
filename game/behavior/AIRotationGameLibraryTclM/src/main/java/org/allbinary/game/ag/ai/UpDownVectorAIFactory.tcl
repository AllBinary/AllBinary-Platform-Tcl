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
# package org.allbinary.game.ag.ai

if {[info object isa class ::UpDownVectorAIFactory]} {
    oo::define ::UpDownVectorAIFactory superclass ::JObject
} else {
oo::class create ::UpDownVectorAIFactory {
    superclass ::JObject
}
}

oo::define ::UpDownVectorAIFactory {
    method initDefaults_UpDownVectorAIFactory {} {
    }
    method initFields_UpDownVectorAIFactory {} {
        return
    }

    constructor {} {
        my initDefaults_UpDownVectorAIFactory
        next
        my initFields_UpDownVectorAIFactory
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        return [::UpDownVectorAI new $ownerLayerInterface $gameInput]
    }
}
jregisterclass {org.allbinary.game.ag.ai.UpDownVectorAIFactory} ::UpDownVectorAIFactory {::ArtificialIntelligenceInterfaceFactoryInterface}

namespace eval ::UpDownVectorAIFactory {
}


