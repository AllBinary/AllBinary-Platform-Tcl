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

if {[info object isa class ::SpinnerAI]} {
    oo::define ::SpinnerAI superclass ::BasicAI
} else {
oo::class create ::SpinnerAI {
    superclass ::BasicAI
}
}

oo::define ::SpinnerAI {
    method initDefaults_SpinnerAI {} {
        my variable isEven direction
        set isEven false
        set direction {}
    }
    method initFields_SpinnerAI {} {
        
        
        return
    }
    
    constructor {direction ownerLayerInterface gameInput} {
        my initDefaults_SpinnerAI
        next $ownerLayerInterface $gameInput
        my jset direction $direction
    }
    

    method processAI {allBinaryLayerManager} {
        my variable isEven
        if {$isEven} {
            my [jsupermethod [self class] processKeyAI] [[my jget direction] get 0]
            my jset isEven false
        } else {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM1]
            my jset isEven true
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.SpinnerAI} ::SpinnerAI

namespace eval ::SpinnerAI {
}


