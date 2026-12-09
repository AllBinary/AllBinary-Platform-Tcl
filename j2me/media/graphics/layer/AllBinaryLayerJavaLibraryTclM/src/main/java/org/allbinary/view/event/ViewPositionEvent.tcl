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
# package org.allbinary.view.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::ViewPositionEvent]} {
    oo::define ::ViewPositionEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::ViewPositionEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::ViewPositionEvent {
    method initDefaults_ViewPositionEvent {} {
    }
    method initFields_ViewPositionEvent {} {
        return
    }
    
    constructor {anyType} {
        my initDefaults_ViewPositionEvent
        next $anyType
        my initFields_ViewPositionEvent
    }
}
jregisterclass {org.allbinary.view.event.ViewPositionEvent} ::ViewPositionEvent

namespace eval ::ViewPositionEvent {
}


