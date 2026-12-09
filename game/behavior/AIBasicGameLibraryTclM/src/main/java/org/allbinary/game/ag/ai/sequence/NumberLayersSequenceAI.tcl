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

if {[info object isa class ::NumberLayersSequenceAI]} {
    oo::define ::NumberLayersSequenceAI superclass ::SequenceAI
} else {
oo::class create ::NumberLayersSequenceAI {
    superclass ::SequenceAI
}
}

oo::define ::NumberLayersSequenceAI {
    method initDefaults_NumberLayersSequenceAI {} {
        my jset numberOfLayersLeft 0
    }
    method initFields_NumberLayersSequenceAI {} {
        
        return
    }
    
    constructor {numberOfEnemiesLeft artificialIntelligenceInterface ownerLayerInterface gameInput} {
        my initDefaults_NumberLayersSequenceAI
        next $artificialIntelligenceInterface $ownerLayerInterface $gameInput
        my initFields_NumberLayersSequenceAI
        my jset numberOfLayersLeft $numberOfEnemiesLeft
    }
    

    method processAI {allBinaryLayerManager} {
        if {[expr {[my getIndex] == 0}]} {
            if {[expr {[$allBinaryLayerManager getSize] < [my jget numberOfLayersLeft]}]} {
                my setIndex 1
            }
        }
        my [jsupermethod [self class] processAI] $allBinaryLayerManager
    }
}
jregisterclass {org.allbinary.game.ag.ai.sequence.NumberLayersSequenceAI} ::NumberLayersSequenceAI

namespace eval ::NumberLayersSequenceAI {
}


