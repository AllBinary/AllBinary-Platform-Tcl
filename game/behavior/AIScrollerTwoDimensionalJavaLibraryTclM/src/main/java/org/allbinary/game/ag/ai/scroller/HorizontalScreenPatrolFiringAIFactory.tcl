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

if {[info object isa class ::HorizontalScreenPatrolFiringAIFactory]} {
    oo::define ::HorizontalScreenPatrolFiringAIFactory superclass ::JObject
} else {
oo::class create ::HorizontalScreenPatrolFiringAIFactory {
    superclass ::JObject
}
}

oo::define ::HorizontalScreenPatrolFiringAIFactory {
    method initDefaults_HorizontalScreenPatrolFiringAIFactory {} {
    }
    method initFields_HorizontalScreenPatrolFiringAIFactory {} {
        return
    }

    constructor {} {
        my initDefaults_HorizontalScreenPatrolFiringAIFactory
        next
        my initFields_HorizontalScreenPatrolFiringAIFactory
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        return [::HorizontalScreenPatrolAI new $hashtable $ownerLayerInterface $gameInput]
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolFiringAIFactory} ::HorizontalScreenPatrolFiringAIFactory {::ArtificialIntelligenceInterfaceFactoryInterface}

namespace eval ::HorizontalScreenPatrolFiringAIFactory {
}


