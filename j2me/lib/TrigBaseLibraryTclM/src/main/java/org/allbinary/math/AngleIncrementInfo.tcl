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
# package org.allbinary.math

if {[info object isa class ::AngleIncrementInfo]} {
    oo::define ::AngleIncrementInfo superclass ::JObject
} else {
oo::class create ::AngleIncrementInfo {
    superclass ::JObject
}
}

oo::define ::AngleIncrementInfo {
    method initDefaults_AngleIncrementInfo {} {
        my jset angleIncrement 0
        my jset DOWN_FRAME {}
        my jset UP_FRAME {}
        my jset LEFT_FRAME {}
        my jset RIGHT_FRAME {}
        my jset frameUtil {}
    }
    method initFields_AngleIncrementInfo {} {
        
        
        
        
        
        my jset frameUtil [::FrameUtil::getInstance]
        return
    }
    
    constructor {angleIncrement} {
        my initDefaults_AngleIncrementInfo
        next
        my initFields_AngleIncrementInfo
        my jset angleIncrement $angleIncrement
        set angleFactory [::AngleFactory::getInstance]
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        my jset DOWN_FRAME [$smallIntegerSingletonFactory getAt [jdiv [[$angleFactory jget DOWN] getValue] [my jget angleIncrement]]]
        my jset UP_FRAME [$smallIntegerSingletonFactory getAt [jint [[$angleFactory jget UP] getValue]]]
        my jset LEFT_FRAME [$smallIntegerSingletonFactory getAt [jdiv [[$angleFactory jget LEFT] getValue] [my jget angleIncrement]]]
        my jset RIGHT_FRAME [$smallIntegerSingletonFactory getAt [jdiv [[$angleFactory jget RIGHT] getValue] [my jget angleIncrement]]]
    }
    

    method getFrameAngle {frame} {
        return [[my jget frameUtil] getFrameAngle $frame [jint [my jget angleIncrement]]]
    }
    

    method getAngleIncrement {} {
        return [my jget angleIncrement]
    }
    

    method toString {} {
        return [jstr [[[::StringMaker new] append [::AngleIncrementInfo::staticGet_INCREMENT]] appendshort [my jget angleIncrement]]]
    }
    

    method getClosestGeneralDirection {angle} {
        set closestDirection [[::SmallIntegerSingletonFactory::getInstance] getAt 360]
        if {[expr {[jint [expr {[junbox [my jget UP_FRAME] intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection [my jget UP_FRAME]
        }
        if {[expr {[jint [expr {[junbox [my jget DOWN_FRAME] intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection [my jget DOWN_FRAME]
        }
        if {[expr {[jint [expr {[junbox [my jget LEFT_FRAME] intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection [my jget LEFT_FRAME]
        }
        if {[expr {[jint [expr {[junbox [my jget RIGHT_FRAME] intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection [my jget RIGHT_FRAME]
        }
        return [junbox $closestDirection intValue]
    }
}
jregisterclass {org.allbinary.math.AngleIncrementInfo} ::AngleIncrementInfo

namespace eval ::AngleIncrementInfo {
    variable INCREMENTValue {}
    variable INCREMENTSet 0
    proc staticGet_INCREMENT {} {
        variable INCREMENTValue
        variable INCREMENTSet
        if {!$INCREMENTSet} {
            set INCREMENTSet 1
            set INCREMENTValue "Inc: "
        }
        return $INCREMENTValue
    }
    proc staticSet_INCREMENT {value} {
        variable INCREMENTValue
        variable INCREMENTSet
        set INCREMENTSet 1
        set INCREMENTValue $value
    }
}


