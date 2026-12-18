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
# package org.allbinary.android.input

if {[info object isa class ::VirtualKeyboard]} {
    oo::define ::VirtualKeyboard superclass ::JObject
} else {
oo::class create ::VirtualKeyboard {
    superclass ::JObject
}
}

oo::define ::VirtualKeyboard {
    method initDefaults_VirtualKeyboard {} {
    }
    method initFields_VirtualKeyboard {} {
        return
    }

    constructor {} {
        next
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onVirtualKeyboardEvent {virtualKeyboardEvent} {
    }
    

    method forceHide {} {
    }
    

    method hide {} {
    }
}
jregisterclass {org.allbinary.android.input.VirtualKeyboard} ::VirtualKeyboard

namespace eval ::VirtualKeyboard {
    variable NULL_VIRTUAL_KEYBOARDValue {}
    variable NULL_VIRTUAL_KEYBOARDSet 0
    proc staticGet_NULL_VIRTUAL_KEYBOARD {} {
        variable NULL_VIRTUAL_KEYBOARDValue
        variable NULL_VIRTUAL_KEYBOARDSet
        if {!$NULL_VIRTUAL_KEYBOARDSet} {
            set NULL_VIRTUAL_KEYBOARDSet 1
            set NULL_VIRTUAL_KEYBOARDValue [::VirtualKeyboard new]
        }
        return $NULL_VIRTUAL_KEYBOARDValue
    }
    proc staticSet_NULL_VIRTUAL_KEYBOARD {value} {
        variable NULL_VIRTUAL_KEYBOARDValue
        variable NULL_VIRTUAL_KEYBOARDSet
        set NULL_VIRTUAL_KEYBOARDSet 1
        set NULL_VIRTUAL_KEYBOARDValue $value
    }
}


