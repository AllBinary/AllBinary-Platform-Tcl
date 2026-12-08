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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LurchAI}

if {[info object isa class ::LurchRotationAI]} {
    oo::define ::LurchRotationAI superclass ::LurchAI
} else {
oo::class create ::LurchRotationAI {
    superclass ::LurchAI
}
}

oo::define ::LurchRotationAI {
    method initDefaults_LurchRotationAI {} {
        my jset rotationAnimationInterface {}
    }
    method initFields_LurchRotationAI {} {
        
        return
    }
    
    constructor {ownerLayerInterface gameInput} {
        my initDefaults_LurchRotationAI
        next $ownerLayerInterface $gameInput
        my initFields_LurchRotationAI
        set rotationAnimationInterfaceCompositeInterface [my getOwnerLayerInterface]
        my jset rotationAnimationInterface [$rotationAnimationInterfaceCompositeInterface getRotationAnimationInterface]
        my update
    }
    

    method reverse {} {
        my [jsupermethod [self class] reverse]
        my update
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        if {[expr {[my jget currentRelativeAngle] == 0}]} {
            set rotationAnimationInterface [my jget rotationAnimationInterface]
            set angleIncrementInfo [[$rotationAnimationInterface getAngleInfoP] getAngleIncrementInfo]
            set rotationAnimationInterfaceCompositeInterface [my getOwnerLayerInterface]
            $rotationAnimationInterfaceCompositeInterface setFrame [junbox [$angleIncrementInfo jget RIGHT_FRAME] intValue]
        } elseif {[expr {[my jget currentRelativeAngle] == 180}]} {
            set rotationAnimationInterface [my jget rotationAnimationInterface]
            set angleIncrementInfo [[$rotationAnimationInterface getAngleInfoP] getAngleIncrementInfo]
            set rotationAnimationInterfaceCompositeInterface [my getOwnerLayerInterface]
            $rotationAnimationInterfaceCompositeInterface setFrame [junbox [$angleIncrementInfo jget LEFT_FRAME] intValue]
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.ag.ai.LurchRotationAI} ::LurchRotationAI

namespace eval ::LurchRotationAI {
}


