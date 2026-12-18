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

if {[info object isa class ::NumberInSameGroupSequence]} {
    oo::define ::NumberInSameGroupSequence superclass ::JObject
} else {
oo::class create ::NumberInSameGroupSequence {
    superclass ::JObject
}
}

oo::define ::NumberInSameGroupSequence {
    method initDefaults_NumberInSameGroupSequence {} {
        my variable NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO NUMBER_ON_SAME_TEAM_SEQUENCE_ONE NUMBER_ON_SAME_TEAM_SEQUENCE_TWO NUMBER_ON_SAME_TEAM_SEQUENCE_THREE NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE NUMBER_ON_SAME_TEAM_SEQUENCE_SIX NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT NUMBER_ON_SAME_TEAM_SEQUENCE_NINE NUMBER_ON_SAME_TEAM_SEQUENCE
        set NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_ONE {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_TWO {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_THREE {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_SIX {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE_NINE {}
        set NUMBER_ON_SAME_TEAM_SEQUENCE {}
    }
    method initFields_NumberInSameGroupSequence {} {
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_NumberInSameGroupSequence
        next
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO [$smallIntegerSingletonFactory getAt 100]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_ONE [$smallIntegerSingletonFactory getAt 101]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_TWO [$smallIntegerSingletonFactory getAt 102]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_THREE [$smallIntegerSingletonFactory getAt 103]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR [$smallIntegerSingletonFactory getAt 104]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE [$smallIntegerSingletonFactory getAt 105]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_SIX [$smallIntegerSingletonFactory getAt 106]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN [$smallIntegerSingletonFactory getAt 107]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT [$smallIntegerSingletonFactory getAt 108]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE_NINE [$smallIntegerSingletonFactory getAt 109]
        my jset NUMBER_ON_SAME_TEAM_SEQUENCE [jarrayfrom [list [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_ONE] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_THREE] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_SIX] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT] [my jget NUMBER_ON_SAME_TEAM_SEQUENCE_NINE]] {ClassOrInterfaceType}]
    }
}
jregisterclass {org.allbinary.game.ag.ai.NumberInSameGroupSequence} ::NumberInSameGroupSequence

namespace eval ::NumberInSameGroupSequence {
    proc getInstance {} {
        return [::NumberInSameGroupSequence new]
    }
}


