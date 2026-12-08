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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::DisplayChangeEventHandler]} {
    oo::define ::DisplayChangeEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::DisplayChangeEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::DisplayChangeEventHandler {
    method initDefaults_DisplayChangeEventHandler {} {
    }
    method initFields_DisplayChangeEventHandler {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_DisplayChangeEventHandler
        next
        my initFields_DisplayChangeEventHandler
    }
    

    method process {eventObject eventListenerInterface} {
        set displayChangeEventListener $eventListenerInterface
        $displayChangeEventListener onDisplayChangeEvent $eventObject
    }
}
jregisterclass {org.allbinary.graphics.displayable.event.DisplayChangeEventHandler} ::DisplayChangeEventHandler

namespace eval ::DisplayChangeEventHandler {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::DisplayChangeEventHandler new]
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
        return [::DisplayChangeEventHandler::staticGet_SINGLETON]
    }
}


