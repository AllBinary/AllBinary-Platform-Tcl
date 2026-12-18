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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PacePatrolAI}

if {[info object isa class ::TerrainPatrolAI]} {
    oo::define ::TerrainPatrolAI superclass ::PacePatrolAI
} else {
oo::class create ::TerrainPatrolAI {
    superclass ::PacePatrolAI
}
}

oo::define ::TerrainPatrolAI {
    method initDefaults_TerrainPatrolAI {} {
        my variable terrainEventListener DOWN CLIFF
        set terrainEventListener {}
        set DOWN {}
        set CLIFF {}
    }
    method initFields_TerrainPatrolAI {} {
        my jset terrainEventListener [::TerrainEventListener new]
        my jset DOWN [[::AngleFactory::getInstance] jget DOWN]
        my jset CLIFF [::BasicTerrainInfo new [my jget DOWN]]
        return
    }
    
    constructor {hashtable ownerLayerInterface gameInput} {
        my initDefaults_TerrainPatrolAI
        next $hashtable $ownerLayerInterface $gameInput
        my initFields_TerrainPatrolAI
        [::TerrainEventHandler::getInstance $ownerLayerInterface] addListener [my jget terrainEventListener]
        [my jget terrainEventListener] onTerrainEvent [[::TerrainEventCircularStaticPool::getInstance] getNext [my jget CLIFF]]
    }
    

    method update {} {
        my [jsupermethod [self class] update]
        my changeDirectionIfCliffReached
    }
    

    method changeDirectionIfCliffReached {} {
        set list [[my jget terrainEventListener] getList]
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set terrainEvent [$list removeAt $index]
            set basicTerrainInfo [$terrainEvent getBasicTerrainInfo]
            set angle [$basicTerrainInfo getAngle]
            if {[expr {$angle eq [my jget DOWN]}]} {
                my nextDirection
                if {[expr {![my jget isFollowLimitedByTerrain]}]} {
                    [my jget logUtil] putF "Following Limited" [self] "onTerrainEvent"
                    my jset isFollowLimitedByTerrain true
                }
            }
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.TerrainPatrolAI} ::TerrainPatrolAI

namespace eval ::TerrainPatrolAI {
}


