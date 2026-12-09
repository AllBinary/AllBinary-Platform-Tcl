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

if {[info object isa class ::LurchRotationAIFactory]} {
    oo::define ::LurchRotationAIFactory superclass ::JObject
} else {
oo::class create ::LurchRotationAIFactory {
    superclass ::JObject
}
}

oo::define ::LurchRotationAIFactory {
    method initDefaults_LurchRotationAIFactory {} {
    }
    method initFields_LurchRotationAIFactory {} {
        return
    }

    constructor {} {
        my initDefaults_LurchRotationAIFactory
        next
        my initFields_LurchRotationAIFactory
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        return [::LurchRotationAI new $ownerLayerInterface $gameInput]
    }
}
jregisterclass {org.allbinary.game.ag.ai.LurchRotationAIFactory} ::LurchRotationAIFactory {::ArtificialIntelligenceInterfaceFactoryInterface}

namespace eval ::LurchRotationAIFactory {
}


