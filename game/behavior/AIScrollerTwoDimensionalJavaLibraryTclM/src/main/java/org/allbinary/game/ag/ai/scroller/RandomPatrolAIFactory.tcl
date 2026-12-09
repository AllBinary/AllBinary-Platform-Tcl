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
# package org.allbinary.game.ag.ai.scroller

if {[info object isa class ::RandomPatrolAIFactory]} {
    oo::define ::RandomPatrolAIFactory superclass ::JObject
} else {
oo::class create ::RandomPatrolAIFactory {
    superclass ::JObject
}
}

oo::define ::RandomPatrolAIFactory {
    method initDefaults_RandomPatrolAIFactory {} {
    }
    method initFields_RandomPatrolAIFactory {} {
        return
    }

    constructor {} {
        my initDefaults_RandomPatrolAIFactory
        next
        my initFields_RandomPatrolAIFactory
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        return [::RandomPatrolAI new $hashtable $ownerLayerInterface $gameInput]
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.RandomPatrolAIFactory} ::RandomPatrolAIFactory {::ArtificialIntelligenceInterfaceFactoryInterface}

namespace eval ::RandomPatrolAIFactory {
}


