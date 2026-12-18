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
# package org.allbinary.game.layer.hud

if {[info object isa class ::LapInfo]} {
    oo::define ::LapInfo superclass ::JObject
} else {
oo::class create ::LapInfo {
    superclass ::JObject
}
}

oo::define ::LapInfo {
    method initDefaults_LapInfo {} {
        my variable numberOfLaps totalLaps
        set numberOfLaps 0
        set totalLaps 0
    }
    method initFields_LapInfo {} {
        
        
        return
    }
    
    constructor {totalLaps} {
        my initDefaults_LapInfo
        next
        my jset totalLaps $totalLaps
        my jset numberOfLaps 1
    }
    

    method add {} {
        my jpostinc numberOfLaps 1
    }
    

    method getCurrentLap {} {
        return [my jget numberOfLaps]
    }
    

    method getTotalLaps {} {
        return [my jget totalLaps]
    }
    

    method isDone {} {
        if {[expr {[my jget numberOfLaps] >= [my jget totalLaps]}]} {
            return true
        }
        return false
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "isDone: "
        $stringBuffer appendboolean [my isDone]
        $stringBuffer append " CurrentLap: "
        $stringBuffer appendint [my getCurrentLap]
        $stringBuffer append " Total Laps: "
        $stringBuffer appendint [my getTotalLaps]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.layer.hud.LapInfo} ::LapInfo

namespace eval ::LapInfo {
    variable NULL_LAP_INFOValue {}
    variable NULL_LAP_INFOSet 0
    proc staticGet_NULL_LAP_INFO {} {
        variable NULL_LAP_INFOValue
        variable NULL_LAP_INFOSet
        if {!$NULL_LAP_INFOSet} {
            set NULL_LAP_INFOSet 1
            set NULL_LAP_INFOValue [::LapInfo new [expr {-1}]]
        }
        return $NULL_LAP_INFOValue
    }
    proc staticSet_NULL_LAP_INFO {value} {
        variable NULL_LAP_INFOValue
        variable NULL_LAP_INFOSet
        set NULL_LAP_INFOSet 1
        set NULL_LAP_INFOValue $value
    }
}


