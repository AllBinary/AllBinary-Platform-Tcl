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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CommandFormInputProcessor}

if {[info object isa class ::PopupCommandFormInputProcessor]} {
    oo::define ::PopupCommandFormInputProcessor superclass ::CommandFormInputProcessor
} else {
oo::class create ::PopupCommandFormInputProcessor {
    superclass ::CommandFormInputProcessor
}
}

oo::define ::PopupCommandFormInputProcessor {
    method initDefaults_PopupCommandFormInputProcessor {} {
    }
    method initFields_PopupCommandFormInputProcessor {} {
        return
    }
    
    constructor {gameKeyEventList playerInputId gameCanvas form popupMenuInputProcessor} {
        my initDefaults_PopupCommandFormInputProcessor
        next $gameKeyEventList $playerInputId $gameCanvas $form
        my initFields_PopupCommandFormInputProcessor
    }
    

    method processInput {key} {
        return [my [jsupermethod [self class] processInput] $key]
    }
    

    method processMotionInput {motionGestureEvent} {
        my [jsupermethod [self class] processMotionInput] $motionGestureEvent
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.PopupCommandFormInputProcessor} ::PopupCommandFormInputProcessor

namespace eval ::PopupCommandFormInputProcessor {
}


