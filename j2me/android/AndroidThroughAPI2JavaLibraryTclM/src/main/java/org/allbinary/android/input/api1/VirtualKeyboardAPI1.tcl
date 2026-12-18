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
# package org.allbinary.android.input.api1
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::VirtualKeyboard}

if {[info object isa class ::VirtualKeyboardAPI1]} {
    oo::define ::VirtualKeyboardAPI1 superclass ::VirtualKeyboard
} else {
oo::class create ::VirtualKeyboardAPI1 {
    superclass ::VirtualKeyboard
}
}

oo::define ::VirtualKeyboardAPI1 {
    method initDefaults_VirtualKeyboardAPI1 {} {
    }
    method initFields_VirtualKeyboardAPI1 {} {
        return
    }
    
    constructor {activity} {
        next
    }
    

    method onVirtualKeyboardEvent {virtualKeyboardEvent} {
        my [jsupermethod [self class] onVirtualKeyboardEvent] $virtualKeyboardEvent
    }
    

    method onEvent {eventObject} {
        my [jsupermethod [self class] onEvent] $eventObject
    }
}
jregisterclass {org.allbinary.android.input.api1.VirtualKeyboardAPI1} ::VirtualKeyboardAPI1 {::VirtualKeyboardEventListenerInterface}

namespace eval ::VirtualKeyboardAPI1 {
    variable MIN_APIValue {}
    variable MIN_APISet 0
    proc staticGet_MIN_API {} {
        variable MIN_APIValue
        variable MIN_APISet
        if {!$MIN_APISet} {
            set MIN_APISet 1
            set MIN_APIValue 1
        }
        return $MIN_APIValue
    }
    proc staticSet_MIN_API {value} {
        variable MIN_APIValue
        variable MIN_APISet
        set MIN_APISet 1
        set MIN_APIValue $value
    }
    variable MAX_APIValue {}
    variable MAX_APISet 0
    proc staticGet_MAX_API {} {
        variable MAX_APIValue
        variable MAX_APISet
        if {!$MAX_APISet} {
            set MAX_APISet 1
            set MAX_APIValue 2
        }
        return $MAX_APIValue
    }
    proc staticSet_MAX_API {value} {
        variable MAX_APIValue
        variable MAX_APISet
        set MAX_APISet 1
        set MAX_APIValue $value
    }
}


