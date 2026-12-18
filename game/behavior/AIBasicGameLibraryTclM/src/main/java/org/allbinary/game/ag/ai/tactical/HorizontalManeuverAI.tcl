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
# package org.allbinary.game.ag.ai.tactical
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicAI}

if {[info object isa class ::HorizontalManeuverAI]} {
    oo::define ::HorizontalManeuverAI superclass ::BasicAI
} else {
oo::class create ::HorizontalManeuverAI {
    superclass ::BasicAI
}
}

oo::define ::HorizontalManeuverAI {
    method initDefaults_HorizontalManeuverAI {} {
        my variable currentRelativeAngle currentSpeed
        set currentRelativeAngle 0
        set currentSpeed 0
    }
    method initFields_HorizontalManeuverAI {} {
        my jset currentRelativeAngle 0
        
        return
    }
    
    constructor {ownerLayerInterface gameInput} {
        my initDefaults_HorizontalManeuverAI
        next $ownerLayerInterface $gameInput
        my initFields_HorizontalManeuverAI
        my jset currentSpeed 5
    }
    

    method processAI {allBinaryLayerManager} {
        my variable currentRelativeAngle currentSpeed
        set ownerLayerInterface [my getOwnerLayerInterface]
        set x [$ownerLayerInterface getXP]
        if {[expr {[jint [expr {[$ownerLayerInterface getXP] - $currentSpeed}]] <= 0}]} {
            my reverse
            my drop
        }
        if {[expr {[jint [expr {[$ownerLayerInterface getX2] + $currentSpeed}]] > [[::DisplayInfoSingleton::getInstance] getLastWidth]}]} {
            my reverse
            my accelerate
            my drop
        }
        if {[expr {$currentRelativeAngle == 0}]} {
            set x [jint [expr {$x + $currentSpeed}]]
        } elseif {[expr {$currentRelativeAngle == 180}]} {
            set x [jint [expr {$x - $currentSpeed}]]
        }
        $ownerLayerInterface setPosition $x [$ownerLayerInterface getYP] [$ownerLayerInterface getZP]
        if {[expr {$currentRelativeAngle == 0}]} {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM0]
        } elseif {[expr {$currentRelativeAngle == 180}]} {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_POUND]
        }
    }
    

    method reverse {} {
        my variable currentRelativeAngle
        if {[expr {$currentRelativeAngle == 180}]} {
            my jset currentRelativeAngle 0
        } elseif {[expr {$currentRelativeAngle == 0}]} {
            my jset currentRelativeAngle 180
        }
    }
    

    method accelerate {} {
        my variable currentSpeed
        if {[expr {$currentSpeed < 20}]} {
            my jpostinc currentSpeed 1
        }
    }
    

    method drop {} {
        set ownerLayerInterface [my getOwnerLayerInterface]
        set y [$ownerLayerInterface getYP]
        if {[expr {[jint [expr {[$ownerLayerInterface getY2] + [$ownerLayerInterface getHeight]}]] > [[::DisplayInfoSingleton::getInstance] getLastHeight]}]} {
            set y 0
        } else {
            set y [jint [expr {$y + [jint [expr {[$ownerLayerInterface getHeight] + 1}]]}]]
        }
        $ownerLayerInterface setPosition [$ownerLayerInterface getXP] $y [$ownerLayerInterface getZP]
    }
}
jregisterclass {org.allbinary.game.ag.ai.tactical.HorizontalManeuverAI} ::HorizontalManeuverAI

namespace eval ::HorizontalManeuverAI {
}


