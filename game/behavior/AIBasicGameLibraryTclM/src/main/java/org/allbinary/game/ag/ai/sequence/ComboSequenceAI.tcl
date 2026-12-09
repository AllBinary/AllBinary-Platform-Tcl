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
# package org.allbinary.game.ag.ai.sequence
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SequenceAI}

if {[info object isa class ::ComboSequenceAI]} {
    oo::define ::ComboSequenceAI superclass ::SequenceAI
} else {
oo::class create ::ComboSequenceAI {
    superclass ::SequenceAI
}
}

oo::define ::ComboSequenceAI {
    method initDefaults_ComboSequenceAI {} {
    }
    method initFields_ComboSequenceAI {} {
        return
    }
    
    constructor {artificialIntelligenceInterface ownerLayerInterface gameInput} {
        my initDefaults_ComboSequenceAI
        next $artificialIntelligenceInterface $ownerLayerInterface $gameInput
        my initFields_ComboSequenceAI
    }
    

    method processAI {allBinaryLayerManager} {
        set artificialIntelligenceInterfaceArray [my getArtificialIntelligenceInterface]
        set size [$artificialIntelligenceInterfaceArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            my setIndex $index
            my [jsupermethod [self class] processAI] $allBinaryLayerManager
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.sequence.ComboSequenceAI} ::ComboSequenceAI

namespace eval ::ComboSequenceAI {
}


