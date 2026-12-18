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
# package org.allbinary.game.ag.layer.hud.basic.time

if {[info object isa class ::HudTimer]} {
    oo::define ::HudTimer superclass ::JObject
} else {
oo::class create ::HudTimer {
    superclass ::JObject
}
}

oo::define ::HudTimer {
    method initDefaults_HudTimer {} {
        my variable startTime hundredthTime maxTime modifier hundrethsString totalDigits primitiveLongUtil MAX gameTickTimeDelayHelper
        set startTime 0
        set hundredthTime 0
        set maxTime 0
        set modifier 0
        set hundrethsString {}
        set totalDigits 0
        set primitiveLongUtil {}
        set MAX {}
        set gameTickTimeDelayHelper {}
    }
    method initFields_HudTimer {} {
        my jset startTime [expr {-1}]
        
        
        
        my jset hundrethsString [[::PrimitiveLongSingleton::getInstance] jget ZERO]
        my jset totalDigits 1
        
        my jset MAX [jarrayfrom [list [scan "L" %c] [scan "O" %c] [scan "L" %c]] {CHAR}]
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        return
    }
    
    constructor {maxTime} {
        my initDefaults_HudTimer
        next
        my initFields_HudTimer
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen $maxTime]
        my jset maxTime $maxTime
    }
    

    method start {} {
        my jset hundredthTime 0
        my jset startTime [[my jget gameTickTimeDelayHelper] jget startTime]
    }
    

    method get {} {
        return [my jget hundredthTime]
    }
    

    method update {} {
        my variable startTime hundredthTime hundrethsString primitiveLongUtil
        set lastLowerTime $hundredthTime
        set currentTime [expr {[expr {[my jget modifier] + [[my jget gameTickTimeDelayHelper] jget startTime]}] - $startTime}]
        if {[expr {$currentTime < 0}]} {
            set currentTime 0
        }
        my jset hundredthTime [jdiv $currentTime 100]
        if {[expr {$hundredthTime >= [my jget maxTime]}]} {
            if {[expr {$startTime > 0}]} {
                my jset hundrethsString [my jget MAX]
            }
        } elseif {[expr {$lastLowerTime != $hundredthTime}]} {
            my jset hundrethsString [$primitiveLongUtil getCharArray [jint $hundredthTime]]
            my jset totalDigits [$primitiveLongUtil getCurrentTotalDigits]
        }
    }
    

    method reduce {value} {
        my jset modifier [jlong [expr {[my jget modifier] - $value}]]
    }
    

    method add {value} {
        my jset modifier [jlong [expr {[my jget modifier] + $value}]]
    }
    

    method getTimeChars {} {
        return [my jget hundrethsString]
    }
    

    method getCurrentTotalDigits {} {
        return [my jget totalDigits]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.time.HudTimer} ::HudTimer

namespace eval ::HudTimer {
}


