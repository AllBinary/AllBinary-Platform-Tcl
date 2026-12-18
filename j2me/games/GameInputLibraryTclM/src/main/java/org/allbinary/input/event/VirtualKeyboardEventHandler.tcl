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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::VirtualKeyboardEventHandler]} {
    oo::define ::VirtualKeyboardEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::VirtualKeyboardEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::VirtualKeyboardEventHandler {
    method initDefaults_VirtualKeyboardEventHandler {} {
        my variable SHOW_EVENT HIDE_EVENT
        set SHOW_EVENT {}
        set HIDE_EVENT {}
    }
    method initFields_VirtualKeyboardEventHandler {} {
        my jset SHOW_EVENT [::VirtualKeyboardEvent new [[::BooleanFactory::getInstance] jget TRUE]]
        my jset HIDE_EVENT [::VirtualKeyboardEvent new [[::BooleanFactory::getInstance] jget FALSE]]
        return
    }
    
    constructor {} {
        my initDefaults_VirtualKeyboardEventHandler
        next
        my initFields_VirtualKeyboardEventHandler
    }
    
    

    method process {eventObject eventListenerInterface} {
        set virtualKeyboardEventListenerInterface $eventListenerInterface
        $virtualKeyboardEventListenerInterface onVirtualKeyboardEvent $eventObject
    }
    

    method open {} {
        try {
            ::Thread::sleep 120
            my fireEvent [my jget SHOW_EVENT]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "open" $e
        }
    }
    

    method close {} {
        try {
            ::Thread::sleep 120
            my fireEvent [my jget HIDE_EVENT]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CLOSE] $e
        }
    }
}
jregisterclass {org.allbinary.input.event.VirtualKeyboardEventHandler} ::VirtualKeyboardEventHandler

namespace eval ::VirtualKeyboardEventHandler {
    variable gameKeyEventHandlerValue {}
    variable gameKeyEventHandlerSet 0
    proc staticGet_gameKeyEventHandler {} {
        variable gameKeyEventHandlerValue
        variable gameKeyEventHandlerSet
        if {!$gameKeyEventHandlerSet} {
            set gameKeyEventHandlerSet 1
            set gameKeyEventHandlerValue [::VirtualKeyboardEventHandler new]
        }
        return $gameKeyEventHandlerValue
    }
    proc staticSet_gameKeyEventHandler {value} {
        variable gameKeyEventHandlerValue
        variable gameKeyEventHandlerSet
        set gameKeyEventHandlerSet 1
        set gameKeyEventHandlerValue $value
    }
    proc getInstance {} {
        return [::VirtualKeyboardEventHandler::staticGet_gameKeyEventHandler]
    }
}


