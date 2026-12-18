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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicAI}

if {[info object isa class ::ArrayAI]} {
    oo::define ::ArrayAI superclass ::BasicAI
} else {
oo::class create ::ArrayAI {
    superclass ::BasicAI
}
}

oo::define ::ArrayAI {
    method initDefaults_ArrayAI {} {
        my variable artificialIntelligenceInterfaceArray
        set artificialIntelligenceInterfaceArray {}
    }
    method initFields_ArrayAI {} {
        
        return
    }
    
    constructor {artificialIntelligenceInterface ownerLayerInterface gameInput} {
        my initDefaults_ArrayAI
        next $ownerLayerInterface $gameInput
        my jset artificialIntelligenceInterfaceArray $artificialIntelligenceInterface
    }
    

    method processAI {allBinaryLayerManager} {
        my variable artificialIntelligenceInterfaceArray
        set size [$artificialIntelligenceInterfaceArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [$artificialIntelligenceInterfaceArray get $index] processAI $allBinaryLayerManager
        }
    }
    

    method getArtificialIntelligenceInterface {} {
        return [my jget artificialIntelligenceInterfaceArray]
    }
}
jregisterclass {org.allbinary.game.ag.ai.ArrayAI} ::ArrayAI

namespace eval ::ArrayAI {
}


