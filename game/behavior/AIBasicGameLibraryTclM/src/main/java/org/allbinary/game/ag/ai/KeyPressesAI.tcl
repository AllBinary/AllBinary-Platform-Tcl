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

if {[info object isa class ::KeyPressesAI]} {
    oo::define ::KeyPressesAI superclass ::BasicAI
} else {
oo::class create ::KeyPressesAI {
    superclass ::BasicAI
}
}

oo::define ::KeyPressesAI {
    method initDefaults_KeyPressesAI {} {
        my variable on keys
        set on false
        set keys {}
    }
    method initFields_KeyPressesAI {} {
        my jset on true
        
        return
    }
    
    constructor {hashtable ownerLayerInterface gameInput} {
        my initDefaults_KeyPressesAI
        next $ownerLayerInterface $gameInput
        my initFields_KeyPressesAI
        my jset keys [jarray [$hashtable size] {} {ClassOrInterfaceType}]
        set objectArray [[::HashtableUtil::getInstance] getKeysAsArray $hashtable]
        set size [$objectArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget keys] set $index [$hashtable get [$objectArray get $index]]
        }
    }
    

    method processAI {allBinaryLayerManager} {
        my variable keys
        if {[my jget on]} {
            for {set index 0} {[expr {$index < [$keys length]}]} {jpostincr index 1} {
                my [jsupermethod [self class] processKeyAI] [junbox [$keys get $index] intValue]
            }
        }
    }
    

    method toggle {} {
        if {[my isOn]} {
            my setOn false
        } else {
            my setOn true
        }
    }
    

    method disable {} {
        my setOn false
    }
    

    method enable {} {
        my setOn true
    }
    

    method setOn {on} {
        my jset on $on
    }
    

    method isOn {} {
        return [my jget on]
    }
}
jregisterclass {org.allbinary.game.ag.ai.KeyPressesAI} ::KeyPressesAI

namespace eval ::KeyPressesAI {
}


