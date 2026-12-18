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

if {[info object isa class ::GameInputMotionEventProcessorFactory]} {
    oo::define ::GameInputMotionEventProcessorFactory superclass ::JObject
} else {
oo::class create ::GameInputMotionEventProcessorFactory {
    superclass ::JObject
}
}

oo::define ::GameInputMotionEventProcessorFactory {
    method initDefaults_GameInputMotionEventProcessorFactory {} {
    }
    method initFields_GameInputMotionEventProcessorFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.android.input.motion.GameInputMotionEventProcessorFactory} ::GameInputMotionEventProcessorFactory

namespace eval ::GameInputMotionEventProcessorFactory {
    proc getInstance {} {
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        if {[expr {$SDK_VERSION <= 4}]} {
            return [::GameInputMotionEventProcessorAPI1::getInstance]
        } else {
            return [::GameInputMotionEventProcessorAPI5::getInstance]
        }
    }
}


