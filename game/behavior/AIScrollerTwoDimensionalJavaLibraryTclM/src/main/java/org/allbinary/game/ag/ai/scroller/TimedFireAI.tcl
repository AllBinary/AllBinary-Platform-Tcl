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

if {[info object isa class ::TimedFireAI]} {
    oo::define ::TimedFireAI superclass ::BasicAI
} else {
oo::class create ::TimedFireAI {
    superclass ::BasicAI
}
}

oo::define ::TimedFireAI {
    method initDefaults_TimedFireAI {} {
        my variable maxFireDelayTimeHelper delay
        set maxFireDelayTimeHelper {}
        set delay 0
    }
    method initFields_TimedFireAI {} {
        my jset maxFireDelayTimeHelper [::TimeDelayHelper new 0]
        
        return
    }
    
    constructor {delay ownerLayerInterface gameInput} {
        my initDefaults_TimedFireAI
        next $ownerLayerInterface $gameInput
        my initFields_TimedFireAI
        my jset delay $delay
    }
    

    method processAI {allBinaryLayerManager} {
        my variable maxFireDelayTimeHelper
        set timeFiredInterface [my getOwnerLayerInterface]
        if {[expr {[$maxFireDelayTimeHelper isTime [[::GameTickTimeDelayHelperFactory::getInstance] jget startTime]] && [expr {[expr {[$timeFiredInterface getLastFireTime] + [$maxFireDelayTimeHelper jget delay]}] < [$maxFireDelayTimeHelper getStartTime]}]}]} {
            my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM1]
            $maxFireDelayTimeHelper jset delay [my jget delay]
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.TimedFireAI} ::TimedFireAI

namespace eval ::TimedFireAI {
    variable TIMEValue {}
    variable TIMESet 0
    proc staticGet_TIME {} {
        variable TIMEValue
        variable TIMESet
        if {!$TIMESet} {
            set TIMESet 1
            set TIMEValue [[::SmallIntegerSingletonFactory::getInstance] getAt 1]
        }
        return $TIMEValue
    }
    proc staticSet_TIME {value} {
        variable TIMEValue
        variable TIMESet
        set TIMESet 1
        set TIMEValue $value
    }
}


