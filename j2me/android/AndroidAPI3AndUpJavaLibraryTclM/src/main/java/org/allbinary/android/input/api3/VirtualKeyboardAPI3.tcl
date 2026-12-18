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
# package org.allbinary.android.input.api3
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::VirtualKeyboard}

if {[info object isa class ::VirtualKeyboardAPI3]} {
    oo::define ::VirtualKeyboardAPI3 superclass ::VirtualKeyboard
} else {
oo::class create ::VirtualKeyboardAPI3 {
    superclass ::VirtualKeyboard
}
}

oo::define ::VirtualKeyboardAPI3 {
    method initDefaults_VirtualKeyboardAPI3 {} {
        my variable virtualKeyboard activity showVirtualKeyboardRunnable hideVirtualKeyboardRunnable
        set virtualKeyboard false
        set activity {}
        set showVirtualKeyboardRunnable {}
        set hideVirtualKeyboardRunnable {}
    }
    method initFields_VirtualKeyboardAPI3 {} {
        
        
        
        
        return
    }
    
    constructor {activity} {
        my initDefaults_VirtualKeyboardAPI3
        next
        my jset activity $activity
        my jset showVirtualKeyboardRunnable [::ShowVirtualKeyboardRunnable new [my jget activity]]
        my jset hideVirtualKeyboardRunnable [::HideVirtualKeyboardRunnable new [my jget activity]]
        set virtualKeyboardEventHandler [::VirtualKeyboardEventHandler::getInstance]
        $virtualKeyboardEventHandler removeAllListeners
        $virtualKeyboardEventHandler addListenerInterface [self]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onVirtualKeyboardEvent {virtualKeyboardEvent} {
        set isShow [$virtualKeyboardEvent getSource]
        if {[junbox $isShow booleanValue]} {
            my showVirtualKeyboard
        } else {
            my hideVirtualKeyboard
        }
    }
    

    method forceHide {} {
        my hideVirtualKeyboard
    }
    

    method hide {} {
        if {[my jget virtualKeyboard]} {
            my forceHide
        }
    }
    
    method showVirtualKeyboard {args} {
        if {[llength $args] == 0} {
        [my jget activity] runOnUiThread [my jget showVirtualKeyboardRunnable]
        my jset virtualKeyboard true
            return
        }
        return [next {*}$args]
    }
    
    method hideVirtualKeyboard {args} {
        if {[llength $args] == 0} {
        [my jget activity] runOnUiThread [my jget hideVirtualKeyboardRunnable]
        my jset virtualKeyboard false
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.android.input.api3.VirtualKeyboardAPI3} ::VirtualKeyboardAPI3 {::VirtualKeyboardEventListenerInterface}

namespace eval ::VirtualKeyboardAPI3 {
    variable MAX_APIValue {}
    variable MAX_APISet 0
    proc staticGet_MAX_API {} {
        variable MAX_APIValue
        variable MAX_APISet
        if {!$MAX_APISet} {
            set MAX_APISet 1
            set MAX_APIValue [::Integer::staticGet_MAX_VALUE]
        }
        return $MAX_APIValue
    }
    proc staticSet_MAX_API {value} {
        variable MAX_APIValue
        variable MAX_APISet
        set MAX_APISet 1
        set MAX_APIValue $value
    }
    variable MIN_APIValue {}
    variable MIN_APISet 0
    proc staticGet_MIN_API {} {
        variable MIN_APIValue
        variable MIN_APISet
        if {!$MIN_APISet} {
            set MIN_APISet 1
            set MIN_APIValue 3
        }
        return $MIN_APIValue
    }
    proc staticSet_MIN_API {value} {
        variable MIN_APIValue
        variable MIN_APISet
        set MIN_APISet 1
        set MIN_APIValue $value
    }
}


