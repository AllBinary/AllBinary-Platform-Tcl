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

if {[info object isa class ::UpDownVectorAI]} {
    oo::define ::UpDownVectorAI superclass ::BasicAI
} else {
oo::class create ::UpDownVectorAI {
    superclass ::BasicAI
}
}

oo::define ::UpDownVectorAI {
    method initDefaults_UpDownVectorAI {} {
        my variable velocityInterface index
        set velocityInterface {}
        set index 0
    }
    method initFields_UpDownVectorAI {} {
        
        my jset index 0
        return
    }
    
    constructor {ownerLayerInterface gameInput} {
        my initDefaults_UpDownVectorAI
        next $ownerLayerInterface $gameInput
        my initFields_UpDownVectorAI
        set velocityInterfaceCompositeInterface [my getOwnerLayerInterface]
        my jset velocityInterface [$velocityInterfaceCompositeInterface getVelocityProperties]
        [[my jget velocityInterface] getVelocityYBasicDecimalP] setint 0
    }
    

    method processAI {allBinaryLayerManager} {
        my variable velocityInterface index
        set y [jint [expr {[[my getOwnerLayerInterface] getHeight] * 270}]]
        if {[expr {$index < 5}]} {
            set basicDecimal [$velocityInterface getVelocityYBasicDecimalP]
            $basicDecimal setint 0
            $basicDecimal addint $y
            my jpostinc index 1
        } elseif {[expr {$index < 10}]} {
            set basicDecimal [$velocityInterface getVelocityYBasicDecimalP]
            $basicDecimal setint 0
            $basicDecimal subtractint $y
            my jpostinc index 1
        } else {
            my jset index 0
            my processAI $allBinaryLayerManager
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.UpDownVectorAI} ::UpDownVectorAI

namespace eval ::UpDownVectorAI {
}


