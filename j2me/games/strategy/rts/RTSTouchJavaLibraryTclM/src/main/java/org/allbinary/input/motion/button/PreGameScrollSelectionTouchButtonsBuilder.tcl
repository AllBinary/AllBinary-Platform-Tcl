# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseTouchInput}

if {[info object isa class ::PreGameScrollSelectionTouchButtonsBuilder]} {
    oo::define ::PreGameScrollSelectionTouchButtonsBuilder superclass ::BaseTouchInput
} else {
oo::class create ::PreGameScrollSelectionTouchButtonsBuilder {
    superclass ::BaseTouchInput
}
}

oo::define ::PreGameScrollSelectionTouchButtonsBuilder {
    method initFields_PreGameScrollSelectionTouchButtonsBuilder {} {
        my jset logUtil {}
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        next
        my initFields_PreGameScrollSelectionTouchButtonsBuilder
    }
    

    method getList {} {
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget GET_LIST]
            set list [::BasicArrayListD new]
            set touchButtonLocationHelper [::TouchButtonLocationHelper new]
            set commonButtons [::CommonButtons::getInstance]
            set basicTouchButtonCellPositionFactory [::BasicTouchButtonCellPositionFactory new]
            set LEFT [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget LEFT] [::TouchButtonStrafeLeftResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget TOP_LEFT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            set RIGHT [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget RIGHT] [::TouchButtonStrafeRightResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget TOP_RIGHT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            set START [::TouchButton::createButton [[::BasicTouchInputFactory::getInstance] jget SPECIAL_BUTTON_FIVE] [::TouchButtonStartResource::getInstance] [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget BOTTOM_RIGHT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            $list add $LEFT
            $list add $RIGHT
            $list add $START
            return $list
        } on error {e} {
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET_LIST] $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
    }
}

namespace eval ::PreGameScrollSelectionTouchButtonsBuilder {
}


