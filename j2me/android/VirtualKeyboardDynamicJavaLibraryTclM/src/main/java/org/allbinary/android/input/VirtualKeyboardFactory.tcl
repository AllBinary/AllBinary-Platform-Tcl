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

if {[info object isa class ::VirtualKeyboardFactory]} {
    oo::define ::VirtualKeyboardFactory superclass ::JObject
} else {
oo::class create ::VirtualKeyboardFactory {
    superclass ::JObject
}
}

oo::define ::VirtualKeyboardFactory {
    method initDefaults_VirtualKeyboardFactory {} {
    }
    method initFields_VirtualKeyboardFactory {} {
        return
    }

    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.android.input.VirtualKeyboardFactory} ::VirtualKeyboardFactory

namespace eval ::VirtualKeyboardFactory {
    variable virtualKeyboardValue {}
    variable virtualKeyboardSet 0
    proc staticGet_virtualKeyboard {} {
        variable virtualKeyboardValue
        variable virtualKeyboardSet
        if {!$virtualKeyboardSet} {
            set virtualKeyboardSet 1
            set virtualKeyboardValue [::VirtualKeyboard::staticGet_NULL_VIRTUAL_KEYBOARD]
        }
        return $virtualKeyboardValue
    }
    proc staticSet_virtualKeyboard {value} {
        variable virtualKeyboardValue
        variable virtualKeyboardSet
        set virtualKeyboardSet 1
        set virtualKeyboardValue $value
    }
    proc init {activity} {
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        if {[expr {$SDK_VERSION <= 2}]} {
            ::VirtualKeyboardFactory::staticSet_virtualKeyboard [::VirtualKeyboardAPI1 new $activity]
        } else {
            ::VirtualKeyboardFactory::staticSet_virtualKeyboard [::VirtualKeyboardAPI3 new $activity]
        }
    }
    proc getInstance {} {
        return [::VirtualKeyboardFactory::staticGet_virtualKeyboard]
    }
}


