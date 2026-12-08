# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::LastDisplayChangeEventHandler]} {
    oo::define ::LastDisplayChangeEventHandler superclass ::BasicEventHandler
} else {
oo::class create ::LastDisplayChangeEventHandler {
    superclass ::BasicEventHandler
}
}

oo::define ::LastDisplayChangeEventHandler {
    method initDefaults_LastDisplayChangeEventHandler {} {
    }
    method initFields_LastDisplayChangeEventHandler {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_LastDisplayChangeEventHandler
        next
        my initFields_LastDisplayChangeEventHandler
    }
    

    method process {eventObject eventListenerInterface} {
        set displayChangeEventListener $eventListenerInterface
        $displayChangeEventListener onDisplayChangeEvent $eventObject
    }
}
jregisterclass {org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler} ::LastDisplayChangeEventHandler

namespace eval ::LastDisplayChangeEventHandler {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::LastDisplayChangeEventHandler new]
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
        return [::LastDisplayChangeEventHandler::staticGet_SINGLETON]
    }
}


