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
    method initFields_LurchRotationAIFactory {} {
        return
    }

    constructor {} {
        next
        my initFields_LurchRotationAIFactory
    }
    

    method getInstance {hashtable ownerLayerInterface gameInput} {
        return [::LurchRotationAI new $ownerLayerInterface $gameInput]
    }
}

namespace eval ::LurchRotationAIFactory {
}


