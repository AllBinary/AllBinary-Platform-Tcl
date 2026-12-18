#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MotionEventProcessor}

if {[info object isa class ::NoMotionEventProcessor]} {
    oo::define ::NoMotionEventProcessor superclass ::MotionEventProcessor
} else {
oo::class create ::NoMotionEventProcessor {
    superclass ::MotionEventProcessor
}
}

oo::define ::NoMotionEventProcessor {
    method initDefaults_NoMotionEventProcessor {} {
    }
    method initFields_NoMotionEventProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.android.input.motion.NoMotionEventProcessor} ::NoMotionEventProcessor

namespace eval ::NoMotionEventProcessor {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::MotionEventProcessor new]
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
        return [::NoMotionEventProcessor::staticGet_SINGLETON]
    }
}


