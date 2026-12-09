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
# package org.allbinary.input.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::VirtualKeyboardEvent]} {
    oo::define ::VirtualKeyboardEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::VirtualKeyboardEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::VirtualKeyboardEvent {
    method initDefaults_VirtualKeyboardEvent {} {
    }
    method initFields_VirtualKeyboardEvent {} {
        return
    }
    
    constructor {anyType} {
        my initDefaults_VirtualKeyboardEvent
        next $anyType
        my initFields_VirtualKeyboardEvent
    }
}
jregisterclass {org.allbinary.input.event.VirtualKeyboardEvent} ::VirtualKeyboardEvent

namespace eval ::VirtualKeyboardEvent {
}


