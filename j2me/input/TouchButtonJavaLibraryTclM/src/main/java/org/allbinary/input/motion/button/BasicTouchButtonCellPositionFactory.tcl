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
# package org.allbinary.input.motion.button

if {[info object isa class ::BasicTouchButtonCellPositionFactory]} {
    oo::define ::BasicTouchButtonCellPositionFactory superclass ::JObject
} else {
oo::class create ::BasicTouchButtonCellPositionFactory {
    superclass ::JObject
}
}

oo::define ::BasicTouchButtonCellPositionFactory {
    method initDefaults_BasicTouchButtonCellPositionFactory {} {
        my variable logUtil commonStrings TOP_RIGHT TOP_LEFT SECOND_FROM_TOP_LEFT SECOND_FROM_TOP_RIGHT TOP_SECOND_FROM_LEFT TOP_SECOND_FROM_RIGHT BOTTOM_RIGHT BOTTOM_SECOND_FROM_RIGHT SECOND_FROM_BOTTOM_RIGHT THIRD_FROM_BOTTOM_RIGHT FOURTH_FROM_BOTTOM_RIGHT SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT BOTTOM_THIRD_FROM_RIGHT BOTTOM_FOURTH_FROM_RIGHT BOTTOM_SECOND_FROM_LEFT SECOND_FROM_BOTTOM_LEFT THIRD_FROM_BOTTOM_LEFT BOTTOM_LEFT SECOND_FROM_BOTTOM_SECOND_FROM_LEFT
        set logUtil {}
        set commonStrings {}
        set TOP_RIGHT {}
        set TOP_LEFT {}
        set SECOND_FROM_TOP_LEFT {}
        set SECOND_FROM_TOP_RIGHT {}
        set TOP_SECOND_FROM_LEFT {}
        set TOP_SECOND_FROM_RIGHT {}
        set BOTTOM_RIGHT {}
        set BOTTOM_SECOND_FROM_RIGHT {}
        set SECOND_FROM_BOTTOM_RIGHT {}
        set THIRD_FROM_BOTTOM_RIGHT {}
        set FOURTH_FROM_BOTTOM_RIGHT {}
        set SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT {}
        set SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT {}
        set SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT {}
        set BOTTOM_THIRD_FROM_RIGHT {}
        set BOTTOM_FOURTH_FROM_RIGHT {}
        set BOTTOM_SECOND_FROM_LEFT {}
        set SECOND_FROM_BOTTOM_LEFT {}
        set THIRD_FROM_BOTTOM_LEFT {}
        set BOTTOM_LEFT {}
        set SECOND_FROM_BOTTOM_SECOND_FROM_LEFT {}
    }
    method initFields_BasicTouchButtonCellPositionFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_BasicTouchButtonCellPositionFactory
        next
        my initFields_BasicTouchButtonCellPositionFactory
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        set touchButtonLocationHelper [::TouchButtonLocationHelper new]
        set cellPositionFactory [::CellPositionFactory::getInstance]
        $cellPositionFactory init [$touchButtonLocationHelper getTotalColumns] [$touchButtonLocationHelper getTotalRows]
        my jset TOP_LEFT [$cellPositionFactory getInstanceColRow 0 0]
        my jset TOP_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 1}]] 0]
        my jset BOTTOM_LEFT [$cellPositionFactory getInstanceColRow 0 [jint [expr {[$touchButtonLocationHelper getTotalRows] - 1}]]]
        my jset BOTTOM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 1}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 1}]]]
        my jset BOTTOM_SECOND_FROM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 2}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 1}]]]
        my jset SECOND_FROM_BOTTOM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 1}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 2}]]]
        my jset SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 2}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 2}]]]
        my jset BOTTOM_SECOND_FROM_LEFT [$cellPositionFactory getInstanceColRow 1 [jint [expr {[$touchButtonLocationHelper getTotalRows] - 1}]]]
        my jset SECOND_FROM_BOTTOM_LEFT [$cellPositionFactory getInstanceColRow 0 [jint [expr {[$touchButtonLocationHelper getTotalRows] - 2}]]]
        my jset SECOND_FROM_BOTTOM_SECOND_FROM_LEFT [$cellPositionFactory getInstanceColRow 1 [jint [expr {[$touchButtonLocationHelper getTotalRows] - 2}]]]
        if {[expr {[$touchButtonLocationHelper getTotalRows] > 2}]} {
            my jset SECOND_FROM_TOP_LEFT [$cellPositionFactory getInstanceColRow 0 1]
            my jset SECOND_FROM_TOP_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 1}]] 1]
        } else {
            my jset SECOND_FROM_TOP_LEFT [$cellPositionFactory jget NONE]
            my jset SECOND_FROM_TOP_RIGHT [$cellPositionFactory jget NONE]
        }
        if {[expr {[$touchButtonLocationHelper getTotalRows] >= 4}]} {
            my jset THIRD_FROM_BOTTOM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 1}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 3}]]]
            my jset FOURTH_FROM_BOTTOM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 1}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 4}]]]
            my jset THIRD_FROM_BOTTOM_LEFT [$cellPositionFactory getInstanceColRow 0 [jint [expr {[$touchButtonLocationHelper getTotalRows] - 3}]]]
        } else {
            my jset THIRD_FROM_BOTTOM_RIGHT [$cellPositionFactory jget NONE]
            my jset FOURTH_FROM_BOTTOM_RIGHT [$cellPositionFactory jget NONE]
            my jset THIRD_FROM_BOTTOM_LEFT [$cellPositionFactory jget NONE]
        }
        if {[expr {[$touchButtonLocationHelper getTotalColumns] >= 4}]} {
            my jset SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 3}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 2}]]]
            my jset SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 4}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 2}]]]
            my jset BOTTOM_THIRD_FROM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 3}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 1}]]]
            my jset BOTTOM_FOURTH_FROM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 4}]] [jint [expr {[$touchButtonLocationHelper getTotalRows] - 1}]]]
            my jset TOP_SECOND_FROM_LEFT [$cellPositionFactory getInstanceColRow 1 0]
            my jset TOP_SECOND_FROM_RIGHT [$cellPositionFactory getInstanceColRow [jint [expr {[$touchButtonLocationHelper getTotalColumns] - 2}]] 0]
        } else {
            my jset SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT [$cellPositionFactory jget NONE]
            my jset SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT [$cellPositionFactory jget NONE]
            my jset BOTTOM_THIRD_FROM_RIGHT [$cellPositionFactory jget NONE]
            my jset BOTTOM_FOURTH_FROM_RIGHT [$cellPositionFactory jget NONE]
            my jset TOP_SECOND_FROM_LEFT [$cellPositionFactory jget NONE]
            my jset TOP_SECOND_FROM_RIGHT [$cellPositionFactory jget NONE]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory} ::BasicTouchButtonCellPositionFactory

namespace eval ::BasicTouchButtonCellPositionFactory {
}


