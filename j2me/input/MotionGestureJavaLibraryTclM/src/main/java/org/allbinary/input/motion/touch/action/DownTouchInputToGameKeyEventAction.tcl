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

if {[info object isa class ::DownTouchInputToGameKeyEventAction]} {
    oo::define ::DownTouchInputToGameKeyEventAction superclass ::GameKeyCompleteMotionGestureInputEvent
} else {
oo::class create ::DownTouchInputToGameKeyEventAction {
    superclass ::GameKeyCompleteMotionGestureInputEvent
}
}

oo::define ::DownTouchInputToGameKeyEventAction {
    method initDefaults_DownTouchInputToGameKeyEventAction {} {
    }
    method initFields_DownTouchInputToGameKeyEventAction {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_DownTouchInputToGameKeyEventAction
        next "Down Action" [[::TouchMotionGestureFactory::getInstance] jget DOWN] [[[::PlatformInputMappingFactory::getInstance] getPersistentInputMappingInstance] getInputMapping]
        my initFields_DownTouchInputToGameKeyEventAction
    }
}
jregisterclass {org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction} ::DownTouchInputToGameKeyEventAction

namespace eval ::DownTouchInputToGameKeyEventAction {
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
        if {[expr {[::DownTouchInputToGameKeyEventAction::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::DownTouchInputToGameKeyEventAction::staticSet_instance [::DownTouchInputToGameKeyEventAction new]
        }
        return [::DownTouchInputToGameKeyEventAction::staticGet_instance]
    }
}


