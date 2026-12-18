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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SequenceAI}

if {[info object isa class ::NumberOnOwnGroupSequenceAI]} {
    oo::define ::NumberOnOwnGroupSequenceAI superclass ::SequenceAI
} else {
oo::class create ::NumberOnOwnGroupSequenceAI {
    superclass ::SequenceAI
}
}

oo::define ::NumberOnOwnGroupSequenceAI {
    method initDefaults_NumberOnOwnGroupSequenceAI {} {
        my variable numberOnSameTeam
        set numberOnSameTeam {}
    }
    method initFields_NumberOnOwnGroupSequenceAI {} {
        
        return
    }
    
    constructor {numberOnSameTeam artificialIntelligenceInterface ownerLayerInterface gameInput} {
        my initDefaults_NumberOnOwnGroupSequenceAI
        next $artificialIntelligenceInterface $ownerLayerInterface $gameInput
        my jset numberOnSameTeam $numberOnSameTeam
    }
    

    method processAI {allBinaryLayerManager} {
        my variable numberOnSameTeam
        set layerInterface [my getOwnerLayerInterface]
        set index [my getIndex]
        if {[expr {[$numberOnSameTeam length] > $index}]} {
            set size [[::GroupLayerManagerListener::getInstance] getGroupSizeFromInterface $layerInterface]
            if {[expr {[junbox [$numberOnSameTeam get $index] intValue] > $size}]} {
                my next
            }
        }
        my [jsupermethod [self class] processAI] $allBinaryLayerManager
    }
}
jregisterclass {org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI} ::NumberOnOwnGroupSequenceAI

namespace eval ::NumberOnOwnGroupSequenceAI {
}


