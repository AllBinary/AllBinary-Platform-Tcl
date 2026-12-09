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

if {[info object isa class ::ScrollOverAllowOutsideAtEndAI]} {
    oo::define ::ScrollOverAllowOutsideAtEndAI superclass ::BasicAI
} else {
oo::class create ::ScrollOverAllowOutsideAtEndAI {
    superclass ::BasicAI
}
}

oo::define ::ScrollOverAllowOutsideAtEndAI {
    method initDefaults_ScrollOverAllowOutsideAtEndAI {} {
    }
    method initFields_ScrollOverAllowOutsideAtEndAI {} {
        return
    }
    
    constructor {ownerLayerInterface gameInput} {
        my initDefaults_ScrollOverAllowOutsideAtEndAI
        next $ownerLayerInterface $gameInput
        my initFields_ScrollOverAllowOutsideAtEndAI
    }
    

    method processAI {allBinaryLayerManager} {
        set ownerLayerInterface [my getOwnerLayerInterface]
        set x [$ownerLayerInterface getXP]
        set y [$ownerLayerInterface getYP]
        set width [$ownerLayerInterface getWidth]
        set height [$ownerLayerInterface getHeight]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {$x > [$displayInfo getLastWidth]}]} {
            $ownerLayerInterface setPosition [expr {-$width}] $y [$ownerLayerInterface getZP]
        }
        if {[expr {$y > [$displayInfo getLastHeight]}]} {
            $ownerLayerInterface setPosition $x [expr {-$height}] [$ownerLayerInterface getZP]
        }
        if {[expr {$x < [expr {-$width}]}]} {
            $ownerLayerInterface setPosition [jint [expr {[$displayInfo getLastWidth] + $width}]] $y [$ownerLayerInterface getZP]
        }
        if {[expr {$y < [expr {-$height}]}]} {
            $ownerLayerInterface setPosition $x [jint [expr {[$displayInfo getLastHeight] + $height}]] [$ownerLayerInterface getZP]
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.ScrollOverAllowOutsideAtEndAI} ::ScrollOverAllowOutsideAtEndAI

namespace eval ::ScrollOverAllowOutsideAtEndAI {
}


