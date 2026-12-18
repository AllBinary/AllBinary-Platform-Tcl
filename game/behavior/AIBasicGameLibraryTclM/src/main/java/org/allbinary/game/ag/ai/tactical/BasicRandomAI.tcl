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

if {[info object isa class ::BasicRandomAI]} {
    oo::define ::BasicRandomAI superclass ::BasicAI
} else {
oo::class create ::BasicRandomAI {
    superclass ::BasicAI
}
}

oo::define ::BasicRandomAI {
    method initDefaults_BasicRandomAI {} {
        my variable i_random inputProbability visitor keyArray myRandomFactory
        set i_random 0
        set inputProbability {}
        set visitor {}
        set keyArray {}
        set myRandomFactory {}
    }
    method initFields_BasicRandomAI {} {
        my jset i_random 0
        
        
        my jset keyArray [jarrayfrom [list [::Canvas::staticGet_UP] [::Canvas::staticGet_DOWN] [::Canvas::staticGet_LEFT] [::Canvas::staticGet_RIGHT] [::Canvas::staticGet_KEY_NUM1] [::Canvas::staticGet_KEY_NUM7] [::Canvas::staticGet_KEY_NUM9]] {INT}]
        my jset myRandomFactory [::MyRandomFactory::getInstance]
        return
    }
    
    constructor {ownerLayerInterface gameInput inputProbability visitor} {
        my initDefaults_BasicRandomAI
        next $ownerLayerInterface $gameInput
        my initFields_BasicRandomAI
        my jset inputProbability $inputProbability
        my jset visitor $visitor
    }
    

    method processAI {allBinaryLayerManager} {
        my variable i_random inputProbability keyArray myRandomFactory
        if {[[$inputProbability getTimeDelayHelper] isTime [[::GameTickTimeDelayHelperFactory::getInstance] jget startTime]]} {
            my jset i_random [$myRandomFactory getAbsoluteNextInt [$inputProbability getMax]]
            set repeat false
            set repeatLikelyhoodIntegerArray [$inputProbability getRepeatLikelyhoodIntegerArray]
            if {[expr {[expr {[my getLastKey] != [expr {-1}]}] && [expr {[junbox [$repeatLikelyhoodIntegerArray get [my getLastKey]] intValue] >= $i_random}]}]} {
                set repeat true
            }
            if {[expr {!$repeat}]} {
                set likelyhoodIntegerArray [$inputProbability getLikelyhoodIntegerArray]
                my jset i_random [$myRandomFactory getAbsoluteNextInt [$inputProbability getMax]]
                set size [$keyArray length]
                set likelyhoodIntegerKeyArray {}
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set key [$keyArray get $index]
                    set likelyhoodIntegerKeyArray [$likelyhoodIntegerArray get $key]
                    if {[expr {[expr {[$likelyhoodIntegerArray length] >= $key}] && [expr {[$likelyhoodIntegerKeyArray get 0] ne {}}]}]} {
                        if {[expr {[expr {$i_random >= [junbox [$likelyhoodIntegerKeyArray get 0] intValue]}] && [expr {$i_random < [junbox [$likelyhoodIntegerKeyArray get 1] intValue]}]}]} {
                            my setLastKey $key
                            break
                        }
                    }
                }
            }
            [my jget visitor] visit [self]
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.tactical.BasicRandomAI} ::BasicRandomAI

namespace eval ::BasicRandomAI {
}


