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

if {[info object isa class ::HorizontalRotationManeuverAIFactory]} {
    oo::define ::HorizontalRotationManeuverAIFactory superclass ::JObject
} else {
oo::class create ::HorizontalRotationManeuverAIFactory {
    superclass ::JObject
}
}

oo::define ::HorizontalRotationManeuverAIFactory {
    method initDefaults_HorizontalRotationManeuverAIFactory {} {
    }
    method initFields_HorizontalRotationManeuverAIFactory {} {
        return
    }

    constructor {} {
        my initDefaults_HorizontalRotationManeuverAIFactory
        next
        my initFields_HorizontalRotationManeuverAIFactory
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        return [::HorizontaRotationManeuverAI new $ownerLayerInterface $gameInput]
    }
}
jregisterclass {org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory} ::HorizontalRotationManeuverAIFactory {::ArtificialIntelligenceInterfaceFactoryInterface}

namespace eval ::HorizontalRotationManeuverAIFactory {
}


