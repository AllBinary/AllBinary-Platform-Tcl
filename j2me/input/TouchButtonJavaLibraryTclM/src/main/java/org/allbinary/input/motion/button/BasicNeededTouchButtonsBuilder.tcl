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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseTouchInput}

if {[info object isa class ::BasicNeededTouchButtonsBuilder]} {
    oo::define ::BasicNeededTouchButtonsBuilder superclass ::BaseTouchInput
} else {
oo::class create ::BasicNeededTouchButtonsBuilder {
    superclass ::BaseTouchInput
}
}

oo::define ::BasicNeededTouchButtonsBuilder {
    method initDefaults_BasicNeededTouchButtonsBuilder {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasicNeededTouchButtonsBuilder {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BasicNeededTouchButtonsBuilder
        next
        my initFields_BasicNeededTouchButtonsBuilder
    }
    

    method getList {} {
        my variable logUtil
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            set list [::BasicArrayListD new]
            set touchButtonLocationHelper [::TouchButtonLocationHelper new]
            set basicTouchButtonCellPositionFactory [::BasicTouchButtonCellPositionFactory new]
            set commonButtons [::CommonButtons::getInstance]
            set animationInterface [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
            set UP [::TouchButton new [[::BasicTouchInputFactory::getInstance] jget UP] $animationInterface $animationInterface [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget SECOND_FROM_BOTTOM_LEFT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            set DOWN [::TouchButton new [[::BasicTouchInputFactory::getInstance] jget DOWN] $animationInterface $animationInterface [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget BOTTOM_LEFT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            set LEFT [::TouchButton new [[::BasicTouchInputFactory::getInstance] jget LEFT] $animationInterface $animationInterface [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget BOTTOM_SECOND_FROM_RIGHT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            set RIGHT [::TouchButton new [[::BasicTouchInputFactory::getInstance] jget RIGHT] $animationInterface $animationInterface [$commonButtons jget NORMAL_BUTTON] [$basicTouchButtonCellPositionFactory jget BOTTOM_RIGHT] [$touchButtonLocationHelper getColumnsRemainderHalf] [$touchButtonLocationHelper getRowsRemainderHalf]]
            $list add $UP
            $list add $DOWN
            $list add $LEFT
            $list add $RIGHT
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET_LIST] $e
            return [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.BasicNeededTouchButtonsBuilder} ::BasicNeededTouchButtonsBuilder

namespace eval ::BasicNeededTouchButtonsBuilder {
}


