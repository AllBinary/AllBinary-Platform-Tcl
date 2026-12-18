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
        my variable angleIncrement DOWN_FRAME UP_FRAME LEFT_FRAME RIGHT_FRAME frameUtil
        set angleIncrement 0
        set DOWN_FRAME {}
        set UP_FRAME {}
        set LEFT_FRAME {}
        set RIGHT_FRAME {}
        set frameUtil {}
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
        my variable DOWN_FRAME UP_FRAME LEFT_FRAME RIGHT_FRAME
        set closestDirection [[::SmallIntegerSingletonFactory::getInstance] getAt 360]
        if {[expr {[jint [expr {[junbox $UP_FRAME intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection $UP_FRAME
        }
        if {[expr {[jint [expr {[junbox $DOWN_FRAME intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection $DOWN_FRAME
        }
        if {[expr {[jint [expr {[junbox $LEFT_FRAME intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection $LEFT_FRAME
        }
        if {[expr {[jint [expr {[junbox $RIGHT_FRAME intValue] - [jint $angle]}]] < [jint [expr {[junbox $closestDirection intValue] - [jint $angle]}]]}]} {
            set closestDirection $RIGHT_FRAME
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


