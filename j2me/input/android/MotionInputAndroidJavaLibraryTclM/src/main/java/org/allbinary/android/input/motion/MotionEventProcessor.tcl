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

if {[info object isa class ::MotionEventProcessor]} {
    oo::define ::MotionEventProcessor superclass ::JObject
} else {
oo::class create ::MotionEventProcessor {
    superclass ::JObject
}
}

oo::define ::MotionEventProcessor {
    method initDefaults_MotionEventProcessor {} {
    }
    method initFields_MotionEventProcessor {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method process {motionEvent} {
    }
}
jregisterclass {org.allbinary.android.input.motion.MotionEventProcessor} ::MotionEventProcessor

namespace eval ::MotionEventProcessor {
}


