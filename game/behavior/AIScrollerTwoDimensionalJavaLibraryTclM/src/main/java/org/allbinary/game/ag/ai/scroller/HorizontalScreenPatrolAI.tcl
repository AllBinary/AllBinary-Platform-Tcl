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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicAI}

if {[info object isa class ::HorizontalScreenPatrolAI]} {
    oo::define ::HorizontalScreenPatrolAI superclass ::BasicAI
} else {
oo::class create ::HorizontalScreenPatrolAI {
    superclass ::BasicAI
}
}

oo::define ::HorizontalScreenPatrolAI {
    method initDefaults_HorizontalScreenPatrolAI {} {
        my variable keyDirection displayInfoSingleton firingX firedIndex MAX_FIRE timeDelayHelper secondaryPlayerQueue sound
        set keyDirection 0
        set displayInfoSingleton {}
        set firingX 0
        set firedIndex 0
        set MAX_FIRE 0
        set timeDelayHelper {}
        set secondaryPlayerQueue {}
        set sound {}
    }
    method initFields_HorizontalScreenPatrolAI {} {
        my jset keyDirection [::Canvas::staticGet_LEFT]
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset firingX [[my jget displayInfoSingleton] getLastHalfWidth]
        my jset firedIndex 0
        my jset MAX_FIRE 28
        my jset timeDelayHelper [::TimeDelayHelper new 240]
        my jset secondaryPlayerQueue [::SecondaryPlayerQueueFactory::getInstance]
        
        return
    }
    
    constructor {hashtable ownerLayerInterface gameInput} {
        my initDefaults_HorizontalScreenPatrolAI
        next $ownerLayerInterface $gameInput
        my initFields_HorizontalScreenPatrolAI
        my jset sound [$hashtable get [::HorizontalScreenPatrolAI::staticGet_SOUND]]
        if {[expr {[my jget sound] eq {}}]} {
            ::error [jexception Exception "No Sound Provided!!"]
        }
    }
    

    method processAI {allBinaryLayerManager} {
        my variable displayInfoSingleton firingX firedIndex MAX_FIRE
        my [jsupermethod [self class] processKeyAI] [my jget keyDirection]
        if {[[my jget timeDelayHelper] isTimeTNT]} {
            set layerInterface [my getOwnerLayerInterface]
            set currentOwnerLayerX [$layerInterface getXP]
            if {[expr {$currentOwnerLayerX < [expr {-[$layerInterface getWidth]}]}]} {
                set y [[::MyRandomFactory::getInstance] getAbsoluteNextIntAllowZero 50]
                $layerInterface setPosition [jint [expr {[jint [expr {[$displayInfoSingleton getLastWidth] + [$layerInterface getWidth]}]] + 50}]] $y [$layerInterface getZP]
                my jset firedIndex 0
                my jset firingX [jint [expr {[$displayInfoSingleton getLastHalfWidth] + [[::MyRandomFactory::getInstance] getNextInt [$displayInfoSingleton getLastHalfWidth]]}]]
                [my jget secondaryPlayerQueue] add [my jget sound]
            }
            if {[expr {[expr {$currentOwnerLayerX < $firingX}] && [expr {$currentOwnerLayerX > [expr {-[$layerInterface getWidth]}]}]}]} {
                my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM1]
                set gameLayerManager $allBinaryLayerManager
                set FIRE [expr {[jint [expr {[[$gameLayerManager getGameInfo] getCurrentLevel] + 12}]] >> 2}]
                if {[expr {$FIRE > $MAX_FIRE}]} {
                    set FIRE $MAX_FIRE
                }
                if {[expr {$firedIndex > $FIRE}]} {
                    my jset firedIndex 0
                    my jset firingX [::Integer::staticGet_MIN_VALUE]
                }
                my jpostinc firedIndex 1
            }
        }
    }
    

    method nextDirection {} {
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolAI} ::HorizontalScreenPatrolAI

namespace eval ::HorizontalScreenPatrolAI {
    variable SOUNDValue {}
    variable SOUNDSet 0
    proc staticGet_SOUND {} {
        variable SOUNDValue
        variable SOUNDSet
        if {!$SOUNDSet} {
            set SOUNDSet 1
            set SOUNDValue [[::SmallIntegerSingletonFactory::getInstance] getAt 433]
        }
        return $SOUNDValue
    }
    proc staticSet_SOUND {value} {
        variable SOUNDValue
        variable SOUNDSet
        set SOUNDSet 1
        set SOUNDValue $value
    }
}


