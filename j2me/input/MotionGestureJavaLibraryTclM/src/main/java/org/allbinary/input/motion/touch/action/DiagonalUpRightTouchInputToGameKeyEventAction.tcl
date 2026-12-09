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

if {[info object isa class ::DiagonalUpRightTouchInputToGameKeyEventAction]} {
    oo::define ::DiagonalUpRightTouchInputToGameKeyEventAction superclass ::GameKeyCompleteMotionGestureInputEvent
} else {
oo::class create ::DiagonalUpRightTouchInputToGameKeyEventAction {
    superclass ::GameKeyCompleteMotionGestureInputEvent
}
}

oo::define ::DiagonalUpRightTouchInputToGameKeyEventAction {
    method initDefaults_DiagonalUpRightTouchInputToGameKeyEventAction {} {
    }
    method initFields_DiagonalUpRightTouchInputToGameKeyEventAction {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_DiagonalUpRightTouchInputToGameKeyEventAction
        next "Diagonal Up Right Action" [[::TouchMotionGestureFactory::getInstance] jget DIAGONAL_UP_RIGHT] [[[::PlatformInputMappingFactory::getInstance] getPersistentInputMappingInstance] getInputMapping]
        my initFields_DiagonalUpRightTouchInputToGameKeyEventAction
    }
}
jregisterclass {org.allbinary.input.motion.touch.action.DiagonalUpRightTouchInputToGameKeyEventAction} ::DiagonalUpRightTouchInputToGameKeyEventAction

namespace eval ::DiagonalUpRightTouchInputToGameKeyEventAction {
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
        if {[expr {[::DiagonalUpRightTouchInputToGameKeyEventAction::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::DiagonalUpRightTouchInputToGameKeyEventAction::staticSet_instance [::DiagonalUpRightTouchInputToGameKeyEventAction new]
        }
        return [::DiagonalUpRightTouchInputToGameKeyEventAction::staticGet_instance]
    }
}


