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

if {[info object isa class ::PacePatrolAIFactory]} {
    oo::define ::PacePatrolAIFactory superclass ::JObject
} else {
oo::class create ::PacePatrolAIFactory {
    superclass ::JObject
}
}

oo::define ::PacePatrolAIFactory {
    method initDefaults_PacePatrolAIFactory {} {
    }
    method initFields_PacePatrolAIFactory {} {
        return
    }

    constructor {} {
        my initDefaults_PacePatrolAIFactory
        next
        my initFields_PacePatrolAIFactory
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        $hashtable put [::BasePatrolAI::staticGet_MAX_DISTANCE] [[::SmallIntegerSingletonFactory::getInstance] getAt 220]
        return [::PacePatrolAI new $hashtable $ownerLayerInterface $gameInput]
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.PacePatrolAIFactory} ::PacePatrolAIFactory {::ArtificialIntelligenceInterfaceFactoryInterface}

namespace eval ::PacePatrolAIFactory {
}


