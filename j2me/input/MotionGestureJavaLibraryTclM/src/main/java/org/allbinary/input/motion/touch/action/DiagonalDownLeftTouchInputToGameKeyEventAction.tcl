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
# package org.allbinary.input.motion.touch.action
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameKeyCompleteMotionGestureInputEvent}

if {[info object isa class ::DiagonalDownLeftTouchInputToGameKeyEventAction]} {
    oo::define ::DiagonalDownLeftTouchInputToGameKeyEventAction superclass ::GameKeyCompleteMotionGestureInputEvent
} else {
oo::class create ::DiagonalDownLeftTouchInputToGameKeyEventAction {
    superclass ::GameKeyCompleteMotionGestureInputEvent
}
}

oo::define ::DiagonalDownLeftTouchInputToGameKeyEventAction {
    method initDefaults_DiagonalDownLeftTouchInputToGameKeyEventAction {} {
    }
    method initFields_DiagonalDownLeftTouchInputToGameKeyEventAction {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_DiagonalDownLeftTouchInputToGameKeyEventAction
        next "Diagonal Down Left Action" [[::TouchMotionGestureFactory::getInstance] jget DIAGONAL_DOWN_LEFT] [[[::PlatformInputMappingFactory::getInstance] getPersistentInputMappingInstance] getInputMapping]
        my initFields_DiagonalDownLeftTouchInputToGameKeyEventAction
    }
}
jregisterclass {org.allbinary.input.motion.touch.action.DiagonalDownLeftTouchInputToGameKeyEventAction} ::DiagonalDownLeftTouchInputToGameKeyEventAction

namespace eval ::DiagonalDownLeftTouchInputToGameKeyEventAction {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        if {[expr {[::DiagonalDownLeftTouchInputToGameKeyEventAction::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::DiagonalDownLeftTouchInputToGameKeyEventAction::staticSet_instance [::DiagonalDownLeftTouchInputToGameKeyEventAction new]
        }
        return [::DiagonalDownLeftTouchInputToGameKeyEventAction::staticGet_instance]
    }
}


