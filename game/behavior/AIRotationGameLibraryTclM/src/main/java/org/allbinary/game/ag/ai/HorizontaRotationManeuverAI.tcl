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

if {[info object isa class ::HorizontaRotationManeuverAI]} {
    oo::define ::HorizontaRotationManeuverAI superclass ::BasicAI
} else {
oo::class create ::HorizontaRotationManeuverAI {
    superclass ::BasicAI
}
}

oo::define ::HorizontaRotationManeuverAI {
    method initDefaults_HorizontaRotationManeuverAI {} {
        my variable circularIndexUtil currentSpeedDivisor rotationAnimationInterface baseVelocityInterface velocityInterface
        set circularIndexUtil {}
        set currentSpeedDivisor 0
        set rotationAnimationInterface {}
        set baseVelocityInterface {}
        set velocityInterface {}
    }
    method initFields_HorizontaRotationManeuverAI {} {
        my jset circularIndexUtil [::CircularIndexUtil::createInstanceAt 10 [::Integer::staticGet_MAX_VALUE]]
        my jset currentSpeedDivisor 5
        
        
        
        return
    }
    
    constructor {ownerLayerInterface gameInput} {
        my initDefaults_HorizontaRotationManeuverAI
        next $ownerLayerInterface $gameInput
        my initFields_HorizontaRotationManeuverAI
        set rotationAnimationInterfaceCompositeInterface [my getOwnerLayerInterface]
        my jset rotationAnimationInterface [$rotationAnimationInterfaceCompositeInterface getRotationAnimationInterface]
        set velocityInterfaceCompositeInterface [my getOwnerLayerInterface]
        my jset baseVelocityInterface [$velocityInterfaceCompositeInterface getVelocityProperties]
        my jset velocityInterface [my jget baseVelocityInterface]
        set rotationAnimationInterface [my jget rotationAnimationInterface]
        set angleIncrementInfo [[$rotationAnimationInterface getAngleInfoP] getAngleIncrementInfo]
        $rotationAnimationInterfaceCompositeInterface setFrame [junbox [$angleIncrementInfo jget RIGHT_FRAME] intValue]
    }
    

    method transition {} {
        set rotationAnimationInterface [my jget rotationAnimationInterface]
        set angleIncrementInfo [[$rotationAnimationInterface getAngleInfoP] getAngleIncrementInfo]
        set rotationAnimationInterfaceCompositeInterface [my getOwnerLayerInterface]
        $rotationAnimationInterfaceCompositeInterface setFrame [junbox [$angleIncrementInfo jget RIGHT_FRAME] intValue]
        set allbinaryLayer [my getOwnerLayerInterface]
        $allbinaryLayer setPosition [$allbinaryLayer getXP] 1 [$allbinaryLayer getZP]
    }
    

    method processAI {allBinaryLayerManager} {
        my variable circularIndexUtil currentSpeedDivisor velocityInterface
        set rotationAnimationInterface [my jget rotationAnimationInterface]
        set angleIncrementInfo [[$rotationAnimationInterface getAngleInfoP] getAngleIncrementInfo]
        set frame [[my jget rotationAnimationInterface] getFrame]
        set ownerLayerInterface [my getOwnerLayerInterface]
        if {[expr {[expr {[jint [expr {[$ownerLayerInterface getXP] - [$ownerLayerInterface getWidth]}]] <= 0}] && [expr {$frame == [junbox [$angleIncrementInfo jget LEFT_FRAME] intValue]}]}]} {
            my reverse
            my drop
        }
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {[expr {[jint [expr {[$ownerLayerInterface getX2] + [$ownerLayerInterface getWidth]}]] > [$displayInfo getLastWidth]}] && [expr {$frame == [junbox [$angleIncrementInfo jget RIGHT_FRAME] intValue]}]}]} {
            my reverse
            my accelerate
            my drop
        }
        set index [$circularIndexUtil getIndex]
        if {[expr {[expr {[jrem $index $currentSpeedDivisor] == 0}] && [expr {[jrem $index 2] == 0}]}]} {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_UP]
            $velocityInterface limitMaxXYVelocity [jdiv [$velocityInterface getMaxForwardVelocity] $currentSpeedDivisor]
        }
        $circularIndexUtil next
        if {[expr {$frame == [junbox [$angleIncrementInfo jget LEFT_FRAME] intValue]}]} {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM0]
        } elseif {[expr {$frame == [junbox [$angleIncrementInfo jget RIGHT_FRAME] intValue]}]} {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_POUND]
        }
    }
    

    method reverse {} {
        my variable baseVelocityInterface
        set rotationAnimationInterface [my jget rotationAnimationInterface]
        set angleIncrementInfo [[$rotationAnimationInterface getAngleInfoP] getAngleIncrementInfo]
        set frame [[my jget rotationAnimationInterface] getFrame]
        if {[expr {$frame == [junbox [$angleIncrementInfo jget LEFT_FRAME] intValue]}]} {
            set rotationAnimationInterfaceCompositeInterface [my getOwnerLayerInterface]
            $rotationAnimationInterfaceCompositeInterface setFrame [junbox [$angleIncrementInfo jget RIGHT_FRAME] intValue]
            $baseVelocityInterface zero
        } elseif {[expr {$frame == [junbox [$angleIncrementInfo jget RIGHT_FRAME] intValue]}]} {
            set rotationAnimationInterfaceCompositeInterface [my getOwnerLayerInterface]
            $rotationAnimationInterfaceCompositeInterface setFrame [junbox [$angleIncrementInfo jget LEFT_FRAME] intValue]
            $baseVelocityInterface zero
        }
    }
    

    method accelerate {} {
        my variable currentSpeedDivisor
        if {[expr {$currentSpeedDivisor > 1}]} {
            my jpostinc currentSpeedDivisor -1
        }
    }
    

    method drop {} {
        set displayInfo [::DisplayInfoSingleton::getInstance]
        set ownerLayerInterface [my getOwnerLayerInterface]
        set y [$ownerLayerInterface getYP]
        if {[expr {[jint [expr {[$ownerLayerInterface getY2] + [$ownerLayerInterface getHeight]}]] > [$displayInfo getLastHeight]}]} {
            set y 0
        } else {
            set y [jint [expr {$y + [jint [expr {[$ownerLayerInterface getHeight] + 1}]]}]]
        }
        $ownerLayerInterface setPosition [$ownerLayerInterface getXP] $y [$ownerLayerInterface getZP]
    }
    

    method getId {} {
        return [::ArtificialIntelligence::staticGet_AI_ID]
    }
}
jregisterclass {org.allbinary.game.ag.ai.HorizontaRotationManeuverAI} ::HorizontaRotationManeuverAI {::ArtificialIntelligenceTransitionInterface}

namespace eval ::HorizontaRotationManeuverAI {
}


