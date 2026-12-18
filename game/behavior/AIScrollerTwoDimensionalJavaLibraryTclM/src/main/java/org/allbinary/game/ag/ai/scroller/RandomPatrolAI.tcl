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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasePatrolAI}

if {[info object isa class ::RandomPatrolAI]} {
    oo::define ::RandomPatrolAI superclass ::BasePatrolAI
} else {
oo::class create ::RandomPatrolAI {
    superclass ::BasePatrolAI
}
}

oo::define ::RandomPatrolAI {
    method initDefaults_RandomPatrolAI {} {
        my variable changedDirection
        set changedDirection false
    }
    method initFields_RandomPatrolAI {} {
        my jset changedDirection true
        return
    }
    
    constructor {hashtable ownerLayerInterface gameInput} {
        my initDefaults_RandomPatrolAI
        next $hashtable $ownerLayerInterface $gameInput
        my initFields_RandomPatrolAI
        my updateRandomDistance
    }
    

    method updateRandomDistance {} {
        my jset currentDistance [[::MyRandomFactory::getInstance] getAbsoluteNextInt [junbox [my jget maxDistance] intValue]]
    }
    

    method processAI {allBinaryLayerManager} {
        my variable changedDirection
        my [jsupermethod [self class] update]
        my [jsupermethod [self class] processKeyAI] [my jget keyDirection]
        if {$changedDirection} {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM1]
            my updateRandomDistance
            my jset changedDirection false
        }
    }
    

    method nextDirection {} {
        my [jsupermethod [self class] nextDirection]
        my jset changedDirection true
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.RandomPatrolAI} ::RandomPatrolAI

namespace eval ::RandomPatrolAI {
}


