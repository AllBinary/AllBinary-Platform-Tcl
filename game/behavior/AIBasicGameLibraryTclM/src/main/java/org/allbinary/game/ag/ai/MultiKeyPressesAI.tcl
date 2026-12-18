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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::KeyPressesAI}

if {[info object isa class ::MultiKeyPressesAI]} {
    oo::define ::MultiKeyPressesAI superclass ::KeyPressesAI
} else {
oo::class create ::MultiKeyPressesAI {
    superclass ::KeyPressesAI
}
}

oo::define ::MultiKeyPressesAI {
    method initDefaults_MultiKeyPressesAI {} {
        my variable toggleTimeHelper gameTickTimeDelayHelper
        set toggleTimeHelper {}
        set gameTickTimeDelayHelper {}
    }
    method initFields_MultiKeyPressesAI {} {
        my jset toggleTimeHelper [::TimeDelayHelper new 600]
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        return
    }
    
    constructor {hashtable ownerLayerInterface gameInput} {
        my initDefaults_MultiKeyPressesAI
        next $hashtable $ownerLayerInterface $gameInput
        my initFields_MultiKeyPressesAI
        my update
    }
    

    method processAI {allBinaryLayerManager} {
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        set gameInput [my getGameInput]
        set keys [my jget keys]
        set size [$keys length]
        if {[my isOn]} {
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set key [junbox [$keys get $index] intValue]
                if {[expr {$key != [expr {-1}]}]} {
                    $gameInput add [[my jget gameKeyEventFactory] getInstanceForKey [self] $key]
                }
            }
        } else {
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set key [junbox [$keys get $index] intValue]
                if {[expr {$key != [expr {-1}]}]} {
                    $gameInput addForRemoval [[my jget gameKeyEventFactory] getInstanceForKey [self] $key]
                }
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method toggle {} {
        if {[[my jget toggleTimeHelper] isTime [[my jget gameTickTimeDelayHelper] jget startTime]]} {
            my [jsupermethod [self class] toggle]
            my update
        }
    }
    

    method disable {} {
        if {[[my jget toggleTimeHelper] isTime [[my jget gameTickTimeDelayHelper] jget startTime]]} {
            my [jsupermethod [self class] disable]
            my update
        }
    }
    

    method enable {} {
        if {[[my jget toggleTimeHelper] isTime [[my jget gameTickTimeDelayHelper] jget startTime]]} {
            my [jsupermethod [self class] enable]
            my update
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.MultiKeyPressesAI} ::MultiKeyPressesAI

namespace eval ::MultiKeyPressesAI {
}


