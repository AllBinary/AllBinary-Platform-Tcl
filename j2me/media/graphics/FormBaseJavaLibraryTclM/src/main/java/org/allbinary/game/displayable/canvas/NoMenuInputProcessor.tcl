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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicMenuInputProcessor}

if {[info object isa class ::NoMenuInputProcessor]} {
    oo::define ::NoMenuInputProcessor superclass ::BasicMenuInputProcessor
} else {
oo::class create ::NoMenuInputProcessor {
    superclass ::BasicMenuInputProcessor
}
}

oo::define ::NoMenuInputProcessor {
    method initDefaults_NoMenuInputProcessor {} {
    }
    method initFields_NoMenuInputProcessor {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_NoMenuInputProcessor
        next [[::BasicArrayListUtil::getInstance] getImmutableInstance] [expr {-1}] [::NullCanvas::staticGet_NULL_CANVAS]
        my initFields_NoMenuInputProcessor
    }
    

    method onDownGameKeyEvent {gameKeyEvent} {
    }
    

    method onUpGameKeyEvent {gameKeyEvent} {
    }
    

    method onMotionGestureEvent {motionGestureEvent} {
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.NoMenuInputProcessor} ::NoMenuInputProcessor

namespace eval ::NoMenuInputProcessor {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NoMenuInputProcessor new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::NoMenuInputProcessor::staticGet_SINGLETON]
    }
}


