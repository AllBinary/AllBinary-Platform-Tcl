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
    }
    method initFields_BasicTouchButtonCellPositionFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_BasicTouchButtonCellPositionFactory
        next
        my initFields_BasicTouchButtonCellPositionFactory
    }
    
}
jregisterclass {org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory} ::BasicTouchButtonCellPositionFactory

namespace eval ::BasicTouchButtonCellPositionFactory {
    proc init {} {
    }
}


