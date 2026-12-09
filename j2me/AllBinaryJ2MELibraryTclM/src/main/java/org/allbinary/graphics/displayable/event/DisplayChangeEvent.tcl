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
# package org.allbinary.graphics.displayable.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::DisplayChangeEvent]} {
    oo::define ::DisplayChangeEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::DisplayChangeEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::DisplayChangeEvent {
    method initDefaults_DisplayChangeEvent {} {
    }
    method initFields_DisplayChangeEvent {} {
        return
    }
    
    constructor {anyType} {
        my initDefaults_DisplayChangeEvent
        next $anyType
        my initFields_DisplayChangeEvent
    }
}
jregisterclass {org.allbinary.graphics.displayable.event.DisplayChangeEvent} ::DisplayChangeEvent

namespace eval ::DisplayChangeEvent {
}


